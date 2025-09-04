@extends('layouts.app')

@section('content')
    <div class="row">
        <div class="col-xl">
            <div class="card mb-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">{{ __('create_staff') }}</h5>
                </div>
                <div class="card-body">
                    <form class="row" action="{{ route('admin.staffs.store') }}" method="POST">
                        @csrf
                        <div class="mb-3 col-lg-4">
                            <label for="name" class="form-label">{{ __('name') }}</label>
                            <input type="text" class="form-control" id="name" name="name"
                                placeholder="{{ __('enter_name') }}" value="{{ old('name') }}" />
                            <x-input-error name="name" />
                        </div>

                        <div class="mb-3 col-lg-4">
                            <label for="email" class="form-label">{{ __('email') }}</label>
                            <input type="text" class="form-control" id="email" name="email"
                                placeholder="{{ __('enter_email') }}" value="{{ old('email') }}" />
                            <x-input-error name="email" />
                        </div>

                        <div class="mb-3 form-password-toggle col-lg-4">
                            <label class="form-label" for="password">{{ __('password') }}</label>
                            <div class="input-group input-group-merge">
                                <input type="password" id="password" class="form-control" name="password"
                                    placeholder="&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;"
                                    aria-describedby="password" />
                                <span class="input-group-text cursor-pointer"><i class="bx bx-hide"></i></span>
                            </div>
                            <x-input-error name="password" />
                        </div>
                        <div>
                            <button type="submit" class="btn btn-primary">{{ __('save') }}</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
@endsection
