@use('Illuminate\Support\Str')
@php
    $columns = [
        [
            'label' => 'ID',
            'db_column_name' => 'id',
        ],
        [
            'label' => 'Title',
            'db_column_name' => 'title',
        ],
        [
            'label' => 'Description',
            'db_column_name' => 'description',
        ],
        [
            'label' => 'Category',
            'db_column_name' => 'category.name',
        ],
        [
            'label' => 'Department',
            'db_column_name' => 'department.name',
        ],
        [
            'label' => 'Urgency',
            'db_column_name' => 'urgency',
        ],
        [
            'label' => 'Status',
            'db_column_name' => 'status',
        ],
        [
            'label' => 'Created At',
            'db_column_name' => 'created_at',
        ],
    ];
@endphp

@extends('layouts.app')

@section('content')
    <!-- Header -->
    <div class="d-flex align-items-center justify-content-between mb-4">
        <h4 class="mb-0">{{ __('menu.complaints') }}</h4>
        <a href="{{ route('admin.complaints.create') }}" class="btn btn-primary">
            <i class="menu-icon tf-icons bx bx-plus"></i>
            {{ __('complaint.create_title') }}
        </a>
    </div>

    <!-- Complaints Cards -->
    <div class="row g-4">
        @forelse ($complaints as $complaint)
            <div class="col-12 col-md-6 col-lg-4">
                <x-complaint-card :complaint="$complaint" :staffs="$staffs" />
            </div>
        @empty
            <div class="col-12">
                <div class="card">
                    <div class="card-body text-center py-5">
                        <i class="bx bx-folder-open text-muted" style="font-size: 4rem;"></i>
                        <h5 class="mt-3 text-muted">{{ __('empty.title') }}</h5>
                        <p class="text-muted">{{ __('empty.subtitle') }}</p>
                        <a href="{{ route('complaints.create') }}" class="btn btn-primary">
                            <i class="bx bx-plus me-1"></i>
                            {{ __('empty.button') }}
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
