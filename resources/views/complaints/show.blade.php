@extends('layouts.guest')

@section('content')
    <div class="container" style="margin-top: 15px">
        <!-- Header Section -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="{{ route('home') }}">{{ __('complaints') }}</a></li>
                                <li class="breadcrumb-item active">#{{ $complaint->id }}</li>
                            </ol>
                        </nav>
                        <h4 class="mb-1">{{ $complaint->title }}</h4>
                        <small class="text-muted">{{ __('complaint.show.created') }}
                            {{ $complaint->created_at->diffForHumans() }}</small>
                    </div>
                    @auth
                        <div class="d-flex gap-2">
                            <a href="{{ route('complaints.index') }}" class="btn btn-outline-secondary btn-sm">
                                <i class="bx bx-arrow-back"></i> {{ __('back_to_list') }}
                            </a>
                        </div>
                    @endauth
                </div>
            </div>
        </div>

        <!-- Attachments Section -->
        <div class="card mb-4">
            <div class="card-header">
                <div class="d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">
                        <i class="bx bx-paperclip text-primary me-2"></i>
                        {{ __('attachments') }} ({{ $complaint->attachments->count() }})
                    </h5>
                    {{-- @auth
                        @if (auth()->user()->id === $complaint->user_id || auth()->user()->hasRole('admin'))
                            <button type="button" class="btn btn-outline-primary btn-sm" data-bs-toggle="modal"
                                data-bs-target="#uploadModal">
                                <i class="bx bx-plus me-1"></i>Add Attachment
                            </button>
                        @endif
                    @endauth --}}
                </div>
            </div>
            <div class="card-body">
                @if ($complaint->attachments && $complaint->attachments->count() > 0)
                    <div class="row g-3">
                        @foreach ($complaint->attachments as $attachment)
                            <div class="col-12 col-md-6 col-lg-4">
                                <div class="attachment-item border rounded p-3 h-100 d-flex flex-column">
                                    <div class="d-flex align-items-start justify-content-between mb-2">
                                        <div class="file-icon me-3">
                                            @php
                                                $extension = strtolower(
                                                    pathinfo($attachment->original_name, PATHINFO_EXTENSION),
                                                );
                                                $iconConfig = match ($extension) {
                                                    'pdf' => ['icon' => 'bx-file-pdf', 'color' => 'text-danger'],
                                                    'doc', 'docx' => [
                                                        'icon' => 'bx-file-doc',
                                                        'color' => 'text-primary',
                                                    ],
                                                    'xls', 'xlsx' => [
                                                        'icon' => 'bx-file-excel',
                                                        'color' => 'text-success',
                                                    ],
                                                    'ppt', 'pptx' => [
                                                        'icon' => 'bx-file-powerpoint',
                                                        'color' => 'text-warning',
                                                    ],
                                                    'jpg', 'jpeg', 'png', 'gif', 'webp' => [
                                                        'icon' => 'bx-image',
                                                        'color' => 'text-info',
                                                    ],
                                                    'mp4', 'avi', 'mov', 'wmv' => [
                                                        'icon' => 'bx-video',
                                                        'color' => 'text-purple',
                                                    ],
                                                    'mp3', 'wav', 'ogg' => [
                                                        'icon' => 'bx-music',
                                                        'color' => 'text-success',
                                                    ],
                                                    'zip', 'rar', '7z' => [
                                                        'icon' => 'bx-archive',
                                                        'color' => 'text-secondary',
                                                    ],
                                                    'txt' => ['icon' => 'bx-file-txt', 'color' => 'text-muted'],
                                                    default => ['icon' => 'bx-file', 'color' => 'text-secondary'],
                                                };
                                            @endphp
                                            <i class="bx {{ $iconConfig['icon'] }} {{ $iconConfig['color'] }}"
                                                style="font-size: 2rem;"></i>
                                        </div>

                                        <!-- Dropdown menu for actions -->
                                        <div>
                                            <a class="dropdown-item" href="{{ url('/storage/' . $attachment->path) }}"
                                                download>
                                                <i class="bx bx-download me-2"></i>{{ __('download') }}
                                            </a>
                                        </div>
                                        {{-- <div class="dropdown">
                                            <button class="btn btn-sm btn-outline-secondary dropdown-toggle" type="button"
                                                data-bs-toggle="dropdown">
                                                <i class="bx bx-dots-horizontal-rounded"></i>
                                               
                                            </button>
                                            <ul class="dropdown-menu dropdown-menu-end">
                                                <li>
                                                    <a class="dropdown-item"
                                                        href="{{ url('/storage/' . $attachment->path) }}" target="_blank">
                                                        <i class="bx bx-download me-2"></i>Download
                                                    </a>
                                                </li>
                                                @if (in_array($extension, ['jpg', 'jpeg', 'png', 'gif', 'webp', 'pdf']))
                                                    <li>
                                                        <a class="dropdown-item preview-attachment" href="#"
                                                            data-file-url="{{ url('/storage/' . $attachment->path) }}"
                                                            data-file-type="{{ $extension }}">
                                                            <i class="bx bx-show me-2"></i>Preview
                                                        </a>
                                                    </li>
                                                @endif
                                                @if (auth()->check() && (auth()->user()->id === $complaint->user_id || auth()->user()->hasRole('admin')))
                                                    <li>
                                                        <hr class="dropdown-divider">
                                                    </li>
                                                    <li>
                                                        <a class="dropdown-item text-danger delete-attachment"
                                                            href="#" data-attachment-id="{{ $attachment->id }}">
                                                            <i class="bx bx-trash me-2"></i>Delete
                                                        </a>
                                                    </li>
                                                @endif
                                            </ul>
                                        </div> --}}
                                    </div>

                                    <div class="flex-grow-1">
                                        <h6 class="mb-1 text-truncate" title="{{ $attachment->original_name }}">
                                            {{ $attachment->original_name }}
                                        </h6>
                                        <div class="d-flex justify-content-between text-muted small">
                                            <span>{{ Illuminate\Support\Number::fileSize($attachment->file_size) }}</span>
                                            <span>{{ \Carbon\Carbon::parse($attachment->created_at)->diffForHumans() }}</span>
                                        </div>

                                        <!-- File preview for images -->
                                        @if (in_array($extension, ['jpg', 'jpeg', 'png', 'gif', 'webp']))
                                            <div class="mt-2">
                                                <img src="{{ url('/storage/' . $attachment->path) }}" alt="Thumbnail"
                                                    class="img-fluid rounded"
                                                    style="max-height: 100px; object-fit: cover; cursor: pointer;">
                                            </div>
                                        @endif
                                    </div>
                                </div>
                            </div>
                        @endforeach
                    </div>
                @else
                    <div class="text-center py-5">
                        <i class="bx bx-paperclip text-muted" style="font-size: 4rem;"></i>
                        <h6 class="text-muted mt-3 mb-2">{{ __('no_attachments') }}</h6>
                        {{-- <p class="text-muted mb-3">Upload files to support your complaint</p> --}}
                        {{-- @auth
                            @if (auth()->user()->id === $complaint->user_id || auth()->user()->hasRole('admin'))
                                <button type="button" class="btn btn-primary" data-bs-toggle="modal"
                                    data-bs-target="#uploadModal">
                                    <i class="bx bx-plus me-1"></i>Add First Attachment
                                </button>
                            @endif
                        @endauth --}}
                    </div>
                @endif
            </div>
        </div>

        <div class="row g-4">
            <!-- Main Content -->
            <div class="col-12 col-lg-8">
                <!-- Complaint Details Card -->
                <div class="card mb-4">
                    <div class="card-header">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">
                                <i class="bx bx-file-blank text-primary me-2"></i>
                                {{ __('complaint_details') }}
                            </h5>
                            <div class="d-flex gap-2">
                                @php
                                    $status_config = match ($complaint->status) {
                                        'new' => ['class' => 'bg-label-primary', 'icon' => 'bx-time-five'],
                                        'in_progress' => ['class' => 'bg-label-warning', 'icon' => 'bx-cog'],
                                        'resolved' => ['class' => 'bg-label-success', 'icon' => 'bx-check-circle'],
                                        default => ['class' => 'bg-label-secondary', 'icon' => 'bx-info-circle'],
                                    };

                                    $urgency_config = match ($complaint->urgency) {
                                        'low' => ['class' => 'bg-label-secondary', 'icon' => 'bx-down-arrow-alt'],
                                        'medium' => ['class' => 'bg-label-info', 'icon' => 'bx-minus'],
                                        'high' => ['class' => 'bg-label-warning', 'icon' => 'bx-up-arrow-alt'],
                                        'critical' => ['class' => 'bg-label-danger', 'icon' => 'bx-error'],
                                        default => ['class' => 'bg-label-secondary', 'icon' => 'bx-info-circle'],
                                    };
                                @endphp
                                <span class="badge {{ $status_config['class'] }}">
                                    <i class="bx {{ $status_config['icon'] }} me-1"></i>
                                    {{ ucwords(str_replace('_', ' ', $complaint->status)) }}
                                </span>
                                <span class="badge {{ $urgency_config['class'] }}">
                                    <i class="bx {{ $urgency_config['icon'] }} me-1"></i>
                                    {{ ucfirst($complaint->urgency) }}
                                </span>
                            </div>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <dl class="row">
                                    <dt class="col-sm-4">{{ __('id') }}:</dt>
                                    <dd class="col-sm-8">#{{ $complaint->id }}</dd>

                                    <dt class="col-sm-4">{{ __('category') }}:</dt>
                                    <dd class="col-sm-8">
                                        <span class="badge bg-label-info">{{ $complaint->category->name }}</span>
                                    </dd>

                                    <dt class="col-sm-4">{{ __('department') }}:</dt>
                                    <dd class="col-sm-8">
                                        @if ($complaint->department)
                                            <span
                                                class="badge bg-label-secondary">{{ $complaint->department->name }}</span>
                                        @else
                                            <span class="text-muted">{{ __('not_assigned') }}</span>
                                        @endif
                                    </dd>
                                </dl>
                            </div>
                            <div class="col-md-6">
                                <dl class="row">
                                    <dt class="col-sm-4">{{ __('submitted_by') }}:</dt>
                                    <dd class="col-sm-8">
                                        <div class="d-flex align-items-center">
                                            {{ $complaint->user->name }}
                                        </div>
                                    </dd>

                                    @if ($complaint->resolved_at)
                                        <dt class="col-sm-4">{{ __('resolved_at') }}:</dt>
                                        <dd class="col-sm-8">
                                            <span class="text-success">
                                                <i class="bx bx-check me-1"></i>
                                                {{ \Carbon\Carbon::parse($complaint->resolved_at)->format('M d, Y h:i A') }}
                                            </span>
                                        </dd>
                                    @endif
                                </dl>
                                <dl class="row">
                                    <dt class="col-sm-4">{{ __('assigned_to') }}:</dt>
                                    <dd class="col-sm-8">
                                        <div class="d-flex align-items-center">
                                            {{ $complaint->assigned_user->name ?? 'N/A' }}
                                        </div>
                                    </dd>
                                </dl>
                            </div>
                        </div>

                        <hr class="my-4">

                        <div>
                            <h6 class="mb-3">{{ __('description') }}:</h6>
                            <div class="bg-light p-3 rounded">
                                <p class="mb-0">{{ $complaint->description }}</p>
                            </div>
                        </div>

                        @if ($complaint->resolution_notes)
                            <hr class="my-4">
                            <div>
                                <h6 class="mb-3 text-success">
                                    <i class="bx bx-check-circle me-2"></i>{{ __('resolution_notes') }}:
                                </h6>
                                <div class="bg-success-subtle p-3 rounded border-start border-4 border-success">
                                    <p class="mb-0">{{ $complaint->resolution_notes }}</p>
                                </div>
                            </div>
                        @endif

                        {{-- @if ($complaint->rating)
                            <hr class="my-4">
                            <div>
                                <h6 class="mb-3">
                                    <i class="bx bx-star me-2"></i>User Feedback:
                                </h6>
                                <div class="bg-warning-subtle p-3 rounded">
                                    @if ($complaint->rating)
                                        <div class="mb-2">
                                            <strong>Rating:</strong>
                                            <span class="ms-2">
                                                @for ($i = 1; $i <= 5; $i++)
                                                    <i
                                                        class="bx bx{{ $i <= $complaint->rating ? 's' : '' }}-star text-warning"></i>
                                                @endfor
                                                ({{ $complaint->rating }}/5)
                                            </span>
                                        </div>
                                    @endif
                                </div>
                            </div>
                        @endif --}}
                    </div>
                </div>

                <!-- Comments Section -->
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="bx bx-message-square-dots text-primary me-2"></i>
                            {{ __('comments') }} ({{ $complaint->comments->count() }})
                        </h5>
                    </div>
                    <div class="card-body">
                        <!-- Add Comment Form -->
                        @auth
                            <form action="{{ route('complaints.comments.store', $complaint->uuid) }}" method="POST"
                                class="mb-4">
                                @csrf
                                <div class="d-flex gap-3">
                                    <div class="avatar avatar-sm flex-shrink-0">
                                        <span class="avatar-initial bg-label-primary rounded-circle">
                                            {{ strtoupper(substr(auth()->user()->name, 0, 2)) }}
                                        </span>
                                    </div>
                                    <div class="flex-grow-1">
                                        <textarea name="comment" class="form-control" rows="3" placeholder="{{ __('add_comment_placeholder') }}"
                                            required></textarea>
                                        <div class="d-flex justify-content-end mt-2">
                                            <button type="submit" class="btn btn-primary btn-sm">
                                                <i class="bx bx-send me-1"></i>{{ __('add_comment') }}
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </form>
                            <hr>
                        @else
                            <div class="text-center"><a href="{{ route('login') }}">{{ __('login_to_comment') }}</a></div>
                        @endauth

                        <!-- Comments List -->
                        <div class="comments-list">
                            @forelse($complaint->comments->sortByDesc('created_at') as $comment)
                                <div class="d-flex gap-3 mb-4">
                                    <div class="avatar avatar-sm flex-shrink-0">
                                        <span
                                            class="avatar-initial bg-label-{{ $comment->user_id === $complaint->user_id ? 'primary' : 'secondary' }} rounded-circle">
                                            {{ strtoupper(substr($comment->user->name, 0, 2)) }}
                                        </span>
                                    </div>
                                    <div class="flex-grow-1">
                                        <div class="bg-light rounded">
                                            <div class="d-flex justify-content-between align-items-start mb-2">
                                                <div>
                                                    <strong>{{ $comment->user->name }}</strong>
                                                    @if ($comment->user_id === $complaint->user_id)
                                                        <span
                                                            class="badge bg-label-primary ms-2">{{ __('author') }}</span>
                                                    @endif
                                                </div>
                                                <small
                                                    class="text-muted">{{ $comment->created_at->diffForHumans() }}</small>
                                            </div>
                                            <p class="mb-0">{{ $comment->comment }}</p>
                                        </div>
                                    </div>
                                </div>
                            @empty
                                <div class="text-center py-4">
                                    <i class="bx bx-message-square-dots text-muted" style="font-size: 3rem;"></i>
                                    <p class="text-muted mt-2">{{ __('no_comments_yet') }}</p>
                                </div>
                            @endforelse
                        </div>
                    </div>
                </div>
            </div>

            <!-- Sidebar -->
            <div class="col-12 col-lg-4">
                <!-- Status History Card -->
                <div class="card">
                    <div class="card-header">
                        <h6 class="mb-0">
                            <i class="bx bx-history text-primary me-2"></i>{{ __('status_history') }}
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="timeline">
                            @forelse($complaint->status_histories->sortByDesc('created_at') as $history)
                                <div class="timeline-item">
                                    <div class="timeline-marker">
                                        @php
                                            $marker_class = match ($history->new_status) {
                                                'new' => 'bg-primary',
                                                'in_progress' => 'bg-warning',
                                                'resolved' => 'bg-success',
                                                default => 'bg-secondary',
                                            };
                                        @endphp
                                        <span class="timeline-marker-dot {{ $marker_class }}"></span>
                                    </div>
                                    <div class="timeline-content">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div>
                                                <strong>{{ ucwords(str_replace('_', ' ', $history->new_status)) }}</strong>
                                                @if ($history->old_status)
                                                    <small class="text-muted d-block">
                                                        from {{ ucwords(str_replace('_', ' ', $history->old_status)) }}
                                                    </small>
                                                @endif
                                            </div>
                                            <small class="text-muted">{{ $history->created_at->diffForHumans() }}</small>
                                        </div>
                                    </div>
                                </div>
                            @empty
                                <div class="text-center py-3">
                                    <i class="bx bx-time text-muted" style="font-size: 2rem;"></i>
                                    <p class="text-muted mt-2 mb-0">{{ __('no_status_changes') }}</p>
                                </div>
                            @endforelse
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection

@push('styles')
    <style>
        .timeline {
            position: relative;
            padding-left: 30px;
        }

        .timeline-item {
            position: relative;
            padding-bottom: 20px;
        }

        .timeline-item:not(:last-child):before {
            content: '';
            position: absolute;
            left: -22px;
            top: 20px;
            height: calc(100% - 10px);
            width: 2px;
            background-color: #e3e6ea;
        }

        .timeline-marker {
            position: absolute;
            left: -30px;
            top: 0;
        }

        .timeline-marker-dot {
            display: block;
            width: 16px;
            height: 16px;
            border-radius: 50%;
            border: 2px solid #fff;
            box-shadow: 0 0 0 2px #e3e6ea;
        }

        .timeline-content {
            min-height: 40px;
        }

        .comments-list .avatar {
            width: 32px;
            height: 32px;
        }

        .avatar-initial {
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            font-weight: 500;
        }
    </style>
@endpush

@push('scripts')
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Handle status change with SweetAlert confirmation
            document.querySelectorAll('.status-select').forEach(function(select) {
                select.addEventListener('change', function(e) {
                    const form = this.closest('.status-form');
                    const currentStatus = this.getAttribute('data-current-status');
                    const newStatus = this.value;

                    if (currentStatus === newStatus) {
                        return;
                    }

                    const statusLabels = {
                        'new': 'New',
                        'in_progress': 'In Progress',
                        'resolved': 'Resolved'
                    };

                    Swal.fire({
                        title: 'Confirm Status Change',
                        text: `Are you sure you want to change the status to "${statusLabels[newStatus]}"?`,
                        icon: 'question',
                        showCancelButton: true,
                        confirmButtonColor: '#3085d6',
                        cancelButtonColor: '#d33',
                        confirmButtonText: 'Yes, update it!',
                        cancelButtonText: 'Cancel'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            Swal.fire({
                                title: 'Updating...',
                                text: 'Please wait while we update the status.',
                                allowOutsideClick: false,
                                didOpen: () => {
                                    Swal.showLoading();
                                }
                            });

                            form.submit();
                        } else {
                            this.value = currentStatus;
                        }
                    });
                });
            });
        });
    </script>
@endpush
