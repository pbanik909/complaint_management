@extends('layouts.auth', ['title' => __('register')])

@section('content')
    <h4 class="mb-2">{{ __('register') }}</h4>
    <p class="">{{ __('create_account') }}</p>

    <form id="formAuthentication" class="mb-3" action="{{ route('register') }}" method="POST">
        @csrf
        <div class="mb-3">
            <label for="name" class="form-label">{{ __('name') }}</label>
            <input type="text" class="form-control" id="name" name="name" placeholder="{{ __('enter_name') }}"
                value="{{ old('name') }}" />
            <x-input-error name="name" />
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">{{ __('email') }}</label>
            <input type="text" class="form-control" id="email" name="email" placeholder="{{ __('enter_email') }}"
                value="{{ old('email') }}" />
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

        <button class="btn btn-primary d-grid w-100">{{ __('sign_up') }}</button>
    </form>

    <p class="text-center">
        <span>{{ __('already_have_account') }}</span>
        <a href="{{ route('login') }}">
            <span>{{ __('sign_in_instead') }}</span>
        </a>
    </p>
@endsection
