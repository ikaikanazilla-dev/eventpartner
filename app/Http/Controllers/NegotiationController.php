<?php

namespace App\Http\Controllers;

use App\Models\ActivityLog;
use App\Models\Negotiation;
use App\Models\NegotiationMessage;
use App\Models\SponsorshipSubmission;
use App\Notifications\EventPartnerNotification;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Gate;
use Illuminate\View\View;

class NegotiationController extends Controller
{
    public function show(SponsorshipSubmission $submission): View
    {
        Gate::authorize('view', $submission);

        $negotiation = $submission->negotiation ?? Negotiation::create([
            'submission_id' => $submission->id,
            'status' => 'open',
            'current_offer_amount' => $submission->proposed_amount ?? $submission->package->amount,
        ]);

        // Mark incoming messages as read
        $negotiation->messages()
            ->where('sender_id', '!=', Auth::id())
            ->where('is_read', false)
            ->update(['is_read' => true]);

        $submission->load([
            'event.organizer.organizerProfile',
            'package',
            'sponsor.sponsorProfile',
            'documents',
            'agreement',
        ]);

        $messages = $negotiation->messages()->with('sender')->get();

        return view('negotiations.show', compact('submission', 'negotiation', 'messages'));
    }

    public function sendMessage(Request $request, Negotiation $negotiation): RedirectResponse
    {
        Gate::authorize('sendMessage', $negotiation);

        $validated = $request->validate([
            'body' => ['required', 'string', 'max:3000'],
            'offer_amount' => ['nullable', 'numeric', 'min:0'],
            'attachment' => ['nullable', 'file', 'mimes:pdf,doc,docx,xls,xlsx,jpg,jpeg,png', 'max:10240'],
        ], [
            'body.required' => 'Pesan tidak boleh kosong.',
            'attachment.mimes' => 'Lampiran harus berupa PDF, DOC/DOCX, XLS/XLSX, atau gambar JPG/PNG.',
            'attachment.max' => 'Ukuran lampiran maksimal 10MB.',
        ]);

        $user = Auth::user();
        $submission = $negotiation->submission;

        DB::transaction(function () use ($request, $validated, $negotiation, $user, $submission) {
            $attachmentPath = null;
            $attachmentName = null;
            $attachmentSize = null;

            if ($request->hasFile('attachment')) {
                $file = $request->file('attachment');
                $attachmentPath = $file->store('negotiations/'.$negotiation->id, 'local');
                $attachmentName = $file->getClientOriginalName();
                $attachmentSize = $file->getSize();
            }

            $isOffer = ! empty($validated['offer_amount']);

            NegotiationMessage::create([
                'negotiation_id' => $negotiation->id,
                'sender_id' => $user->id,
                'message_type' => $isOffer ? 'offer' : 'text',
                'body' => $validated['body'],
                'offer_amount' => $validated['offer_amount'] ?? null,
                'attachment_path' => $attachmentPath,
                'attachment_name' => $attachmentName,
                'attachment_size' => $attachmentSize,
            ]);

            $negotiation->update([
                'current_offer_amount' => $validated['offer_amount'] ?? $negotiation->current_offer_amount,
                'last_message_at' => now(),
            ]);

            if ($submission->status === 'submitted' || $submission->status === 'under_review') {
                $submission->update(['status' => 'negotiating']);
            }
        });

        $recipient = $user->id === $submission->sponsor_id
            ? $submission->event->organizer
            : $submission->sponsor;

        $recipient->notify(new EventPartnerNotification(
            title: 'Pesan Negosiasi Baru',
            message: "{$user->name} mengirim pesan pada negosiasi {$submission->event->title}.",
            url: route('negotiations.show', $submission),
            icon: 'solar:chat-round-dots-bold-duotone',
            color: 'primary'
        ));

        ActivityLog::record('negotiation.message', "Pesan negosiasi dikirim pada {$submission->reference_code}.", $negotiation);

        return back()->with('success', 'Pesan berhasil dikirim.');
    }

    public function markDeal(Negotiation $negotiation): RedirectResponse
    {
        Gate::authorize('sendMessage', $negotiation);

        if ($negotiation->status !== 'open') {
            return back()->with('error', 'Negosiasi ini sudah tidak dalam status terbuka.');
        }

        $submission = $negotiation->submission;

        DB::transaction(function () use ($negotiation) {
            $negotiation->update(['status' => 'deal_reached']);

            NegotiationMessage::create([
                'negotiation_id' => $negotiation->id,
                'sender_id' => null,
                'message_type' => 'system',
                'body' => 'Kesepakatan awal telah dicapai oleh '.Auth::user()->name.'. Siap untuk pembuatan draft MoU.',
            ]);
        });

        $recipient = Auth::id() === $submission->sponsor_id
            ? $submission->event->organizer
            : $submission->sponsor;

        $recipient->notify(new EventPartnerNotification(
            title: 'Kesepakatan Negosiasi Tercapai',
            message: "Negosiasi untuk {$submission->event->title} telah mencapai kesepakatan awal.",
            url: route('negotiations.show', $submission),
            icon: 'solar:hand-shake-bold-duotone',
            color: 'success'
        ));

        return back()->with('success', 'Status negosiasi diperbarui menjadi Kesepakatan Tercapai.');
    }
}
