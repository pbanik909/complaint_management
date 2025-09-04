@extends('layouts.auth', ['title' => __('reset_password')])

@section('content')
    <form class="mb-3" action="{{ route('password.store') }}" method="POST">
        @csrf

        <input type="hidden" name="token" value="{{ $request->route('token') }}">

        <div class="mb-3">
            <label for="email" class="form-label">{{ __('email') }}</label>
            <input type="text" class="form-control" id="email" name="email" placeholder="{{ __('enter_email') }}"
                value="{{ old('email', $request->email) }}" />
            <x-input-error name="email" />
        </div>

        <div class="mb-3 form-password-toggle">
            <label class="form-label" for="password">{{ __('password') }}</label>
            <div class="input-group input-group-merge">
                <input type="password" id="password" class="form-control" name="password"
                    placeholder="&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;"
                    aria-describedby="password" />
                <span class="input-group-text cursor-pointer"><i class="bx bx-hide"></i></span>
            </div>
            <x-input-error name="password" />
        </div>

        <div class="mb-3 form-password-toggle">
            <label class="form-label" for="password_confirmation">{{ __('confirm_password') }}</label>
            <div class="input-group input-group-merge">
                <input type="password" id="password_confirmation" class="form-control" name="password_confirmation"
                    placeholder="&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;"
                    aria-describedby="password_confirmation" />
                <span class="input-group-text cursor-pointer"><i class="bx bx-hide"></i></span>
            </div>
            <x-input-error name="password_confirmation" />
        </div>

        <button type="submit" class="btn btn-primary d-grid w-100">{{ __('send_reset_link') }}</button>
    </form>

    <div class="text-center">
        <a href="{{ route('login') }}" class="d-flex align-items-center justify-content-center">
            {{ __('back_to_login') }}
        </a>
    </div>
@endsection
