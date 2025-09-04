@props(['complaint', 'staffs' => collect([])])

<div class="card h-100 complaint-card">
    <div class="card-body d-flex flex-column justify-content-between">
        <div>
            <!-- Header with ID and Status -->
            <div class="d-flex justify-content-between align-items-start mb-3">
                <small class="text-muted">#{{ $complaint->id }}</small>
                @php
                    $status_variant = match ($complaint->status) {
                        'new' => 'primary',
                        'in_progress' => 'warning',
                        'resolved' => 'success',
                        default => 'secondary',
                    };
                @endphp
                <span class="badge bg-label-{{ $status_variant }}">
                    {{ __('complaint.status.' . $complaint->status) }}
                </span>
            </div>

            <!-- Title -->
            <h6 class="card-title mb-2" title="{{ $complaint->title }}">
                {{ str()->limit($complaint->title, 50) }}
            </h6>

            <!-- Description -->
            <p class="card-text text-muted mb-3" title="{{ $complaint->description }}">
                {{ str()->limit($complaint->description, 80) }}
            </p>

            <!-- Meta Information -->
            <div class="mb-3">
                @if ($complaint->category)
                    <div class="d-flex align-items-center mb-2">
                        <i class="bx bx-category text-muted me-2"></i>
                        <small class="text-muted">{{ $complaint->category->name }}</small>
                    </div>
                @endif

                @if ($complaint->department)
                    <div class="d-flex align-items-center mb-2">
                        <i class="bx bx-building text-muted me-2"></i>
                        <small class="text-muted">{{ $complaint->department->name }}</small>
                    </div>
                @endif

                <!-- Urgency -->
                <div class="d-flex align-items-center mb-2">
                    <i class="bx bx-time-five text-muted me-2"></i>
                    @php
                        $urgency_variant = match ($complaint->urgency) {
                            'low' => 'info',
                            'medium' => 'info',
                            'high' => 'primary',
                            'critical' => 'danger',
                            default => 'secondary',
                        };
                    @endphp
                    <span class="badge bg-label-{{ $urgency_variant }} me-1">
                        {{ __('complaint.urgency.' . $complaint->urgency) }}
                    </span>
                </div>

                <!-- Created At -->
                <div class="d-flex align-items-center">
                    <i class="bx bx-calendar text-muted me-2"></i>
                    <small class="text-muted" title="{{ $complaint->created_at->format('M d, Y h:i A') }}">
                        {{ $complaint->created_at->diffForHumans() }}
                    </small>
                </div>
            </div>

            <!-- Rating Section (Simplified) -->
            @if (auth()->user()?->id == $complaint->user_id && $complaint->status == 'resolved')
                <div class="mb-3">
                    <form action="{{ route('complaints.rate', $complaint->uuid) }}" method="POST"
                        class="simple-rating-form">
                        @csrf
                        @method('PATCH')
                        <div class="mb-2">
                            <label class="form-label mb-1 text-muted small">{{ __('complaint.rating.label') }}</label>
                            <div class="d-flex align-items-center">
                                <div class="simple-rating-stars me-2">
                                    @for ($i = 1; $i <= 5; $i++)
                                        <button type="button" class="star-btn p-0 border-0 bg-transparent"
                                            data-rating="{{ $i }}"
                                            aria-label="{{ __('complaint.rating.label') }} {{ $i }}">
                                            <i
                                                class="bx fs-5 {{ ($complaint->rating ?? 0) >= $i ? 'bxs-star text-warning' : 'bx-star text-muted' }}"></i>
                                        </button>
                                    @endfor
                                </div>
                                <input type="hidden" name="rating" value="{{ $complaint->rating ?? 0 }}"
                                    class="rating-input">
                                <button type="submit" class="btn btn-sm btn-outline-primary">
                                    {{ __('complaint.rating.submit') }}
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            @elseif($complaint->rating)
                <div class="mb-3">
                    <small class="text-muted">{{ __('complaint.rating.your_rating') }}</small>
                    <div class="d-flex align-items-center">
                        @for ($i = 1; $i <= 5; $i++)
                            <i
                                class="bx fs-6 {{ $i <= $complaint->rating ? 'bxs-star text-warning' : 'bx-star text-muted' }}"></i>
                        @endfor
                        <small class="text-muted ms-1">{{ $complaint->rating }}/5</small>
                    </div>
                </div>
            @endif
        </div>

        <div>
            <!-- Status Update Form -->
            @if (is_admin())
                <div class="mb-2">
                    <form action="{{ route('admin.complaints.update.status', $complaint->uuid) }}" method="POST"
                        class="form">
                        @csrf
                        @method('PATCH')
                        <div>
                            <label class="form-label mb-0 me-2 text-muted small">{{ __('complaint.form.status') }}</label>
                            <select onchange="update_complaint(this)" name="status"
                                class="form-select form-select-sm status-select"
                                data-current-status="{{ $complaint->status }}">
                                <option value="new" {{ $complaint->status == 'new' ? 'selected' : '' }}>
                                    {{ __('complaint.status.new') }}
                                </option>
                                <option value="in_progress" {{ $complaint->status == 'in_progress' ? 'selected' : '' }}>
                                    {{ __('complaint.status.in_progress') }}
                                </option>
                                <option value="resolved" {{ $complaint->status == 'resolved' ? 'selected' : '' }}>
                                    {{ __('complaint.status.resolved') }}
                                </option>
                            </select>
                        </div>
                    </form>
                </div>
            @endif

            @if (is_admin())
                <div class="mb-2">
                    <form action="{{ route('admin.complaints.update.assign', $complaint->uuid) }}" method="post"
                        class="form">
                        @csrf
                        @method('PATCH')
                        <label class="form-label mb-0 me-2 text-muted small">{{ __('complaint.form.assign') }}</label>
                        <select onchange="update_complaint(this)" name="assigned_to"
                            class="form-select form-select-sm status-select">
                            <option value="">{{ __('complaint.form.not_assigned') }}</option>
                            @foreach ($staffs as $staff)
                                <option value="{{ $staff->id }}" @selected($staff->id == $complaint->assigned_user?->id)>
                                    {{ $staff->name }}
                                </option>
                            @endforeach
                        </select>
                    </form>
                </div>
            @endif

            <div class="w-full">
                <div>
                    <a href="{{ route('complaints.show', $complaint) }}" class="btn btn-sm btn-primary">
                        {{ __('complaint.details') }}
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

@push('scripts')
    <script src="{{ asset('update_complaint.js') }}"></script>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Simple star rating functionality
            document.querySelectorAll('.simple-rating-form').forEach(form => {
                const stars = form.querySelectorAll('.star-btn');
                const ratingInput = form.querySelector('.rating-input');

                stars.forEach(star => {
                    star.addEventListener('click', function() {
                        const rating = this.getAttribute('data-rating');
                        ratingInput.value = rating;

                        // Update visual stars
                        stars.forEach(s => {
                            const starIcon = s.querySelector('i');
                            const starRating = s.getAttribute('data-rating');

                            if (starRating <= rating) {
                                starIcon.classList.remove('bx-star', 'text-muted');
                                starIcon.classList.add('bxs-star', 'text-warning');
                            } else {
                                starIcon.classList.remove('bxs-star', 'text-warning');
                                starIcon.classList.add('bx-star', 'text-muted');
                            }
                        });
                    });
                });
            });
        });
    </script>
@endpush

@push('styles')
    <style>
        .complaint-card {
            transition: 0.2s;
        }

        .complaint-card:hover {
            transform: scale(1.02);
        }
    </style>
@endpush
