@extends('layouts.guest')

@section('content')
    <div class="container" style="margin-top: 15px">
        <!-- Filter Section -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card filter-section">
                    <div class="card-body gap-4">

                        <div class="d-flex align-items-center gap-3 mb-3">
                            <input oninput="debounceFilter({search : this.value})" id="search-input"
                                value="{{ request()->query('search') }}" type="search" class="form-control"
                                placeholder="{{ __('filter.search_placeholder') }}"
                                aria-label="{{ __('filter.search_placeholder') }}" autofocus>

                            <div class="d-flex justify-content-end gap-2">
                                <a href="{{ route('complaints') }}" class="btn btn-outline-secondary">
                                     {{ __('filter.reset') }}
                                </a>
                            </div>
                        </div>

                        <div>
                            <div class="row g-3">
                                <!-- Status -->
                                <div class="col-md-3">
                                    <select class="form-select" name="status" onchange="filter({status:this.value})">
                                        <option value="">{{ __('filter.status.all') }}</option>
                                        @foreach (['new', 'in_progress', 'resolved'] as $status)
                                            <option @selected(request()->query('status') == $status) value="{{ $status }}">
                                                {{ __('status.' . $status) }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>

                                <!-- Urgency -->
                                <div class="col-md-3">
                                    <select class="form-select" name="urgency" onchange="filter({urgency:this.value})">
                                        <option value="">{{ __('filter.urgency.all') }}</option>
                                        @foreach (['low', 'medium', 'high', 'critical'] as $urgency)
                                            <option value="{{ $urgency }}" @selected(request()->query('urgency') == $urgency)>
                                                {{ __('urgency.' . $urgency) }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>

                                <!-- Category -->
                                <div class="col-md-3">
                                    <select class="form-select" onchange="filter({category:this.value})">
                                        <option value="">{{ __('filter.category.all') }}</option>
                                        @foreach ($categories as $category)
                                            <option @selected($category->id == request()->query('category')) value="{{ $category->id }}">
                                                {{ $category->name }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>

                                <!-- Department -->
                                <div class="col-md-3">
                                    <select class="form-select" onchange="filter({department:this.value})">
                                        <option value="">{{ __('filter.department.all') }}</option>
                                        @foreach ($departments as $department)
                                            <option @selected($department->id == request()->query('department')) value="{{ $department->id }}">
                                                {{ $department->name }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>

        <!-- Complaints List -->
        <div class="row g-4">
            @forelse ($complaints as $complaint)
                <div class="col-12 col-md-6 col-lg-4">
                    <x-complaint-card :complaint="$complaint" :staffs="$staffs ?? []" />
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
        <div class="row mt-4">
            @if ($complaints->hasPages())
                {{ $complaints->links() }}
            @endif
        </div>
    </div>
@endsection

@push('scripts')
    <script src="{{ asset('script.js') }}"></script>
@endpush
