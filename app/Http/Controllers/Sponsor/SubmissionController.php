<?php

namespace App\Http\Controllers\Sponsor;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use App\Models\Event;
use App\Models\SponsorshipPackage;
use App\Models\SponsorshipSubmission;
use App\Models\SubmissionDocument;
use App\Notifications\EventPartnerNotification;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Str;
use Illuminate\View\View;

class SubmissionController extends Controller
{
    public function index(Request $request): View
    {
        $query = SponsorshipSubmission::with(['event.category', 'package', 'negotiation', 'agreement'])
            ->where('sponsor_id', Auth::id());

        if ($request->filled('status')) {
            $query->where('status', $request->string('status')->toString());
        }

        $submissions = $query->latest()->paginate(10)->withQueryString();

        return view('sponsor.submissions.index', compact('submissions'));
    }

    public function create(Request $request, Event $event): View|RedirectResponse
    {
        if ($event->status !== 'published' || ! $event->sponsorship_open) {
            return redirect()->route('events.show', $event->slug)
                ->with('error', 'Maaf, pendaftaran sponsorship untuk event ini sedang ditutup.');
        }

        $event->load(['category', 'organizer.organizerProfile', 'packages' => fn ($q) => $q->where('is_active', true)]);
        $sponsor = Auth::user()->load('sponsorProfile');
        $selectedPackageId = $request->integer('package_id');

        return view('sponsor.submissions.create', compact('event', 'sponsor', 'selectedPackageId'));
    }

    public function store(Request $request, Event $event): RedirectResponse
    {
        if ($event->status !== 'published' || ! $event->sponsorship_open) {
            return back()->with('error', 'Event ini tidak menerima pengajuan sponsorship saat ini.');
        }

        $validated = $request->validate([
            'package_id' => ['required', 'exists:sponsorship_packages,id'],
            'company_name' => ['required', 'string', 'max:255'],
            'industry' => ['nullable', 'string', 'max:100'],
            'pic_name' => ['required', 'string', 'max:255'],
            'pic_title' => ['nullable', 'string', 'max:255'],
            'pic_email' => ['required', 'email', 'max:255'],
            'pic_phone' => ['required', 'string', 'max:30'],
            'proposed_amount' => ['nullable', 'numeric', 'min:0'],
            'cooperation_goals' => ['required', 'string', 'max:2000'],
            'special_requests' => ['nullable', 'string', 'max:2000'],
            'proposal_file' => ['required', 'file', 'mimes:pdf,doc,docx,ppt,pptx', 'max:10240'],
            'supporting_file' => ['nullable', 'file', 'mimes:pdf,doc,docx,jpg,jpeg,png', 'max:10240'],
        ], [
            'package_id.required' => 'Silakan pilih paket sponsorship.',
            'proposal_file.required' => 'Dokumen proposal sponsorship wajib diunggah.',
            'proposal_file.mimes' => 'File proposal harus berformat PDF, DOC/DOCX, atau PPT/PPTX.',
            'proposal_file.max' => 'Ukuran file proposal maksimal 10MB.',
        ]);

        $package = SponsorshipPackage::where('id', $validated['package_id'])
            ->where('event_id', $event->id)
            ->where('is_active', true)
            ->firstOrFail();

        if ($package->remaining_slots <= 0) {
            return back()->with('error', 'Kuota untuk paket yang dipilih sudah penuh.')->withInput();
        }

        $submission = DB::transaction(function () use ($request, $validated, $event, $package) {
            $submission = SponsorshipSubmission::create([
                'reference_code' => 'SUB-'.strtoupper(Str::random(6)),
                'event_id' => $event->id,
                'package_id' => $package->id,
                'sponsor_id' => Auth::id(),
                'company_name' => $validated['company_name'],
                'industry' => $validated['industry'] ?? null,
                'pic_name' => $validated['pic_name'],
                'pic_title' => $validated['pic_title'] ?? null,
                'pic_email' => $validated['pic_email'],
                'pic_phone' => $validated['pic_phone'],
                'proposed_amount' => $validated['proposed_amount'] ?? $package->amount,
                'cooperation_goals' => $validated['cooperation_goals'],
                'special_requests' => $validated['special_requests'] ?? null,
                'status' => 'submitted',
            ]);

            $proposal = $request->file('proposal_file');
            $proposalPath = $proposal->store('submissions/'.$submission->id, 'local');

            SubmissionDocument::create([
                'submission_id' => $submission->id,
                'uploaded_by' => Auth::id(),
                'title' => 'Proposal Sponsorship',
                'document_type' => 'proposal',
                'file_path' => $proposalPath,
                'original_name' => $proposal->getClientOriginalName(),
                'mime_type' => $proposal->getClientMimeType() ?? 'application/pdf',
                'file_size' => $proposal->getSize(),
            ]);

            if ($request->hasFile('supporting_file')) {
                $support = $request->file('supporting_file');
                $supportPath = $support->store('submissions/'.$submission->id, 'local');

                SubmissionDocument::create([
                    'submission_id' => $submission->id,
                    'uploaded_by' => Auth::id(),
                    'title' => 'Dokumen Pendukung / Company Profile',
                    'document_type' => 'supporting',
                    'file_path' => $supportPath,
                    'original_name' => $support->getClientOriginalName(),
                    'mime_type' => $support->getClientMimeType() ?? 'application/octet-stream',
                    'file_size' => $support->getSize(),
                ]);
            }

            return $submission;
        });

        $event->organizer->notify(new EventPartnerNotification(
            title: 'Pengajuan Sponsorship Baru',
            message: "{$submission->company_name} mengajukan paket {$package->name} untuk {$event->title}.",
            url: route('organizer.submissions.show', $submission),
            icon: 'solar:document-add-bold-duotone',
            color: 'secondary'
        ));

        ActivityLog::record('submission.created', "Pengajuan {$submission->reference_code} dikirim ke {$event->title}.", $submission);

        return redirect()->route('sponsor.submissions.show', $submission)
            ->with('success', 'Pengajuan sponsorship berhasil dikirim! Penyelenggara akan segera meninjau proposal Anda.');
    }

    public function show(SponsorshipSubmission $submission): View
    {
        Gate::authorize('view', $submission);
        $submission->load(['event.organizer.organizerProfile', 'package', 'documents', 'negotiation', 'agreement']);

        return view('sponsor.submissions.show', compact('submission'));
    }

    public function cancel(SponsorshipSubmission $submission): RedirectResponse
    {
        Gate::authorize('cancel', $submission);
        $submission->update(['status' => 'cancelled']);

        ActivityLog::record('submission.cancelled', "Pengajuan {$submission->reference_code} dibatalkan oleh sponsor.", $submission);

        return back()->with('success', 'Pengajuan sponsorship berhasil dibatalkan.');
    }
}
