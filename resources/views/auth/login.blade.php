@extends('layouts.auth', ['title' => __('sign_in')])

@section('content')
    <h4 class="mb-2">{{ __('welcome') }}</h4>
    <p>{{ __('please_sign_in') }}</p>

    <form id="formAuthentication" class="mb-3" action="{{ route('login') }}" method="POST">
        @csrf
        <div class="mb-3">
            <label for="email" class="form-label">{{ __('email') }}</label>
            <input type="email" class="form-control" id="email" name="email" placeholder="{{ __('enter_email') }}" autofocus
                value="{{ old('email') }}" />
            <x-input-error name="email" />
        </div>
        <div class="mb-3 form-password-toggle">
            <div class="d-flex justify-content-between">
                <label class="form-label" for="password">{{ __('password') }}</label>
                <a href="{{ route('password.request') }}">
                    <small>{{ __('forgot_password') }}</small>
                </a>
            </div>
            <div class="input-group input-group-merge">
                <input type="password" id="password" class="form-control" name="password"
                    placeholder="&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;&#xb7;"
                    aria-describedby="password" />
                <span class="input-group-text cursor-pointer"><i class="bx bx-hide"></i></span>
            </div>
            <x-input-error name="password" />
        </div>
        <div class="mb-3">
            <div class="form-check">
                <input class="form-check-input" type="checkbox" id="remember" name="remember" value="true" />
                <label class="form-check-label" for="remember">{{ __('remember_me') }}</label>
            </div>
        </div>
        <div class="mb-3">
            <button class="btn btn-primary d-grid w-100" type="submit">{{ __('sign_in') }}</button>
        </div>
    </form>

    <p class="text-center">
        <span>{{ __('new_on_platform') }}</span>
        <a href="{{ route('register') }}">
            <span>{{ __('create_account') }}</span>
        </a>
    </p>
@endsection
