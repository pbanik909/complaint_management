@use('Illuminate\Support\Str')

@extends('layouts.app')

@section('content')
    <!-- Header -->
    <div class="d-flex align-items-center justify-content-between mb-4">
        <h4 class="mb-0">{{ __('complaints') }}</h4>
        <a href="{{ route('complaints.create') }}" class="btn btn-primary">
            <i class="menu-icon tf-icons bx bx-plus"></i>
            {{ __('complaint') }}
        </a>
    </div>

    <!-- Complaints Cards -->
    <div class="row g-4">
        @forelse ($complaints as $complaint)
            <div class="col-12 col-md-6 col-lg-4">
                <x-complaint-card :complaint="$complaint" />
            </div>
        @empty
            <div class="col-12">
                <div class="card">
                    <div class="card-body text-center py-5">
                        <i class="bx bx-folder-open text-muted" style="font-size: 4rem;"></i>
                        <h5 class="mt-3 text-muted">{{ __('no_complaints_found') }}</h5>
                        <p class="text-muted">{{ __('no_complaints_description') }}</p>
                        <a href="{{ route('complaints.create') }}" class="btn btn-primary">
                            <i class="bx bx-plus me-1"></i>
                            {{ __('create_first_complaint') }}
                        </a>
                    </div>
                </div>
            </div>
        @endforelse
    </div>

    <!-- Pagination -->
    @if ($complaints->hasPages())
        <div class="mt-4 d-flex justify-content-center">
            {{ $complaints->links() }}
        </div>
    @endif
@endsection
