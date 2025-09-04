@extends('layouts.app')

@section('content')
<div class="row">
    <div class="col-xl">
        <div class="card mb-4">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0">{{ __('complaint.create_title') }}</h5>
            </div>
            <div class="card-body">
                @php
                    $submit_route = auth()->user()->role === 'admin'
                        ? route('admin.complaints.store')
                        : route('complaints.store');
                @endphp

                <form class="row g-3" action="{{ $submit_route }}" method="POST" enctype="multipart/form-data">
                    @csrf

                    @if(is_admin())
                        {{-- User --}}
                        <div class="col-md-6">
                            <label class="form-label" for="user_id">
                                {{ __('complaint.select_user') }} <span class="text-danger">*</span>
                            </label>
                            <select class="form-select" id="user_id" name="user_id" required>
                                <option value="">{{ __('form.select_placeholder') }}</option>
                                @foreach($users as $user)
                                    <option value="{{ $user->id }}" @selected(old('user_id') == $user->id)>{{ $user->name }}</option>
                                @endforeach
                            </select>
                            <x-input-error name="user_id" />
                        </div>
                    @endif

                    {{-- Title --}}
                    <div class="col-md-6">
                        <label class="form-label" for="title">
                            {{ __('complaint.title') }} <span class="text-danger">*</span>
                        </label>
                        <input type="text" class="form-control" id="title" name="title"
                               placeholder="{{ __('complaint.title') }}" value="{{ old('title') }}" required />
                        <x-input-error name="title" />
                    </div>

                    {{-- Category --}}
                    <div class="col-md-6">
                        <label class="form-label" for="category_id">{{ __('complaint.category') }} <span class="text-danger">*</span></label>
                        <select class="form-select" id="category_id" name="category_id" required>
                            <option value="">{{ __('form.select_placeholder') }}</option>
                            @foreach($categories as $category)
                                <option value="{{ $category->id }}" @selected(old('category_id') == $category->id)>{{ $category->name }}</option>
                            @endforeach
                        </select>
                        <x-input-error name="category_id" />
                    </div>

                    {{-- Department --}}
                    <div class="col-md-6">
                        <label class="form-label" for="department_id">{{ __('complaint.department') }} <span class="text-danger">*</span></label>
                        <select class="form-select" id="department_id" name="department_id" required>
                            <option value="">{{ __('form.select_placeholder') }}</option>
                            @foreach($departments as $department)
                                <option value="{{ $department->id }}" @selected(old('department_id') == $department->id)>{{ $department->name }}</option>
                            @endforeach
                        </select>
                        <x-input-error name="department_id" />
                    </div>

                    {{-- Urgency --}}
                    <div class="col-md-6">
                        <label class="form-label" for="urgency">{{ __('complaint.urgency') }} <span class="text-danger">*</span></label>
                        <select class="form-select" id="urgency" name="urgency" required>
                            @foreach(['low', 'medium', 'high', 'critical'] as $urgency)
                                <option value="{{ $urgency }}" @selected(old('urgency') == $urgency)>
                                    {{ __('complaint.urgency.' . $urgency) }}
                                </option>
                            @endforeach
                        </select>
                        <x-input-error name="urgency" />
                    </div>

                    {{-- Description --}}
                    <div class="col-md-6">
                        <label class="form-label" for="description">{{ __('complaint.description') }}</label>
                        <textarea id="description" class="form-control" name="description" rows="5"
                                  placeholder="{{ __('complaint.description') }}">{{ old('description') }}</textarea>
                        <x-input-error name="description" />
                    </div>

                    {{-- Attachments --}}
                    <div class="col-md-6">
                        <label class="form-label" for="attachments">{{ __('complaint.attachments') }}</label>
                        <input type="file" class="form-control" id="attachments" name="attachments[]" multiple />
                        <x-input-error name="attachments" />
                    </div>

                    {{-- Submit --}}
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">{{ __('complaint.save') }}</button>
                    </div>

                </form>
            </div>
        </div>
    </div>
</div>
@endsection
