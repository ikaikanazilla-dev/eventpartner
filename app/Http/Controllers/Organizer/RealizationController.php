<?php

namespace App\Http\Controllers\Organizer;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use App\Models\Agreement;
use App\Models\RealizationDocument;
use App\Models\SponsorshipRealization;
use App\Notifications\EventPartnerNotification;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Gate;
use Illuminate\View\View;

class RealizationController extends Controller
{
    public function index(): View
    {
        $agreements = Agreement::with(['event', 'sponsor', 'package', 'realizations.documents'])
            ->where('organizer_id', Auth::id())
            ->latest()
            ->paginate(10);

        return view('organizer.realizations.index', compact('agreements'));
    }

    public function update(Request $request, SponsorshipRealization $realization): RedirectResponse
    {
        $agreement = $realization->agreement;
        Gate::authorize('updateRealization', $agreement);

        $validated = $request->validate([
            'progress_percentage' => ['required', 'integer', 'min:0', 'max:100'],
            'status' => ['required', 'in:pending,in_progress,submitted_for_verification,completed'],
            'description' => ['nullable', 'string', 'max:2000'],
            'proof' => ['nullable', 'file', 'mimes:pdf,jpg,jpeg,png,doc,docx', 'max:10240'],
        ]);

        $realization->update([
            'progress_percentage' => $validated['progress_percentage'],
            'status' => $validated['status'],
            'description' => $validated['description'] ?? $realization->description,
            'completed_at' => $validated['status'] === 'completed' ? now() : null,
            'updated_by' => Auth::id(),
        ]);

        if ($request->hasFile('proof')) {
            $file = $request->file('proof');
            $path = $file->store('realizations/'.$realization->id, 'local');

            RealizationDocument::create([
                'realization_id' => $realization->id,
                'uploaded_by' => Auth::id(),
                'title' => 'Bukti Realisasi - '.$realization->title,
                'file_path' => $path,
                'original_name' => $file->getClientOriginalName(),
                'mime_type' => $file->getClientMimeType() ?? 'application/octet-stream',
                'file_size' => $file->getSize(),
            ]);
        }

        // Check if all realizations in agreement are completed
        $allCompleted = $agreement->realizations()->where('status', '!=', 'completed')->doesntExist();
        if ($allCompleted && $agreement->realizations()->exists() && $agreement->status === 'active') {
            $agreement->update(['status' => 'completed']);
        }

        $agreement->sponsor->notify(new EventPartnerNotification(
            title: 'Progres Realisasi Diperbarui',
            message: "Progres \"{$realization->title}\" untuk {$agreement->event->title} kini {$validated['progress_percentage']}%.",
            url: route('sponsor.realizations.index'),
            icon: 'solar:flag-bold-duotone',
            color: 'success'
        ));

        ActivityLog::record('realization.updated', "Realisasi {$realization->title} diperbarui ke {$validated['progress_percentage']}%.", $realization);

        return back()->with('success', 'Progres realisasi berhasil diperbarui.');
    }
}
