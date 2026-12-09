@extends('layouts.dashboard')

@section('title', 'Pengajuan Saya')
@section('header', 'Riwayat Pengajuan Sponsorship')
@section('subheader', 'Pantau seluruh status pengajuan proposal sponsorship Anda.')

@section('content')
<div class="clay-surface rounded-[32px] p-6 overflow-x-auto">
    <table class="w-full text-left border-collapse min-w-[700px]">
        <thead>
            <tr class="border-b border-muted/15 text-xs font-bold uppercase text-muted">
                <th class="py-3 px-4">Kode</th>
                <th class="py-3 px-4">Event & Paket</th>
                <th class="py-3 px-4">Penawaran</th>
                <th class="py-3 px-4">Status</th>
                <th class="py-3 px-4 text-right">Aksi</th>
            </tr>
        </thead>
        <tbody class="divide-y divide-muted/10 text-sm">
            @forelse($submissions as $sub)
                <tr>
                    <td class="py-4 px-4 font-bold text-primary text-xs">{{ $sub->reference_code }}</td>
                    <td class="py-4 px-4">
                        <p class="font-bold">{{ $sub->event->title }}</p>
                        <p class="text-xs text-muted">{{ $sub->package->name }}</p>
                    </td>
                    <td class="py-4 px-4 font-bold">Rp {{ number_format((float) ($sub->proposed_amount ?? $sub->package->amount), 0, ',', '.') }}</td>
                    <td class="py-4 px-4">
                        <span class="px-3 py-1 rounded-full text-xs font-bold bg-{{ $sub->status_color }}/15 text-{{ $sub->status_color }}">{{ $sub->status_label }}</span>
                    </td>
                    <td class="py-4 px-4 text-right space-x-2">
                        <a href="{{ route('sponsor.submissions.show', $sub) }}" class="inline-flex px-3 py-1.5 rounded-xl bg-primary/10 text-primary text-xs font-bold">Detail</a>
                        @if($sub->negotiation)
                            <a href="{{ route('negotiations.show', $sub) }}" class="inline-flex px-3 py-1.5 rounded-xl bg-warning/15 text-warning text-xs font-bold">Negosiasi</a>
                        @endif
                        @if($sub->agreement)
                            <a href="{{ route('agreements.show', $sub->agreement) }}" class="inline-flex px-3 py-1.5 rounded-xl bg-success/15 text-success text-xs font-bold">MoU</a>
                        @endif
                    </td>
                </tr>
            @empty
                <tr><td colspan="5" class="py-10 text-center text-muted">Belum ada pengajuan sponsorship.</td></tr>
            @endforelse
        </tbody>
    </table>
    <div class="mt-4">{{ $submissions->links() }}</div>
</div>
@endsection
