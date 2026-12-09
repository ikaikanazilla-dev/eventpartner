@extends('layouts.dashboard')

@section('title', 'Kategori Event')
@section('header', 'Manajemen Kategori Event')

@section('content')
<div class="grid grid-cols-1 lg:grid-cols-12 gap-8">
    <div class="lg:col-span-7 clay-surface rounded-[32px] p-6 space-y-3">
        @foreach($categories as $cat)
            <div class="bg-white/60 rounded-2xl p-4 flex items-center justify-between gap-4">
                <div>
                    <p class="font-bold text-sm">{{ $cat->name }}</p>
                    <p class="text-xs text-muted">{{ $cat->events_count }} event • slug: {{ $cat->slug }}</p>
                </div>
                <form method="POST" action="{{ route('admin.categories.destroy', $cat) }}" onsubmit="return confirm('Hapus kategori?')">
                    @csrf @method('DELETE')
                    <button type="submit" class="px-3 py-1.5 rounded-xl bg-secondary/10 text-secondary text-xs font-bold">Hapus</button>
                </form>
            </div>
        @endforeach
    </div>

    <div class="lg:col-span-5">
        <form method="POST" action="{{ route('admin.categories.store') }}" class="clay-surface rounded-[32px] p-6 space-y-4">
            @csrf
            <h2 class="font-heading font-bold text-lg">Tambah Kategori Baru</h2>
            <div>
                <label class="block text-xs font-bold uppercase text-muted mb-1">Nama Kategori *</label>
                <input type="text" name="name" required class="w-full clay-input px-4 py-2.5 text-sm">
            </div>
            <div>
                <label class="block text-xs font-bold uppercase text-muted mb-1">Warna Badge</label>
                <select name="color" class="w-full clay-input px-4 py-2.5 text-sm">
                    <option value="primary">Violet</option>
                    <option value="secondary">Pink</option>
                    <option value="tertiary">Sky Blue</option>
                    <option value="success">Emerald</option>
                    <option value="warning">Amber</option>
                </select>
            </div>
            <button type="submit" class="w-full clay-btn-primary py-3 text-sm">Simpan Kategori</button>
        </form>
    </div>
</div>
@endsection
