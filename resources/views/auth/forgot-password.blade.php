@extends('layouts.auth', ['title' => __('forgot_password')])

@section('content')
    <h4 class="mb-2">{{ __('forgot_password') }}</h4>
    <p class="mb-4">{{ __('enter_email_reset') }}</p>

    @if (session()->has('status'))
        <div>
            <p class="text-success">{{ session('status') }}</p>
        </div>
    @endif

    <form id="formAuthentication" class="mb-3" action="{{ route('password.email') }}" method="POST">
        @csrf
        <div class="mb-3">
            <label for="email" class="form-label">{{ __('email') }}</label>
            <input type="text" class="form-control" id="email" name="email" placeholder="{{ __('enter_email') }}"
                autofocus />
            <x-input-error name="email" />
        </div>
        <button type="submit" class="btn btn-primary d-grid w-100">{{ __('send_reset_link') }}</button>
    </form>
    <div class="text-center">
        <a href="{{ route('login') }}" class="d-flex align-items-center justify-content-center">
            {{ __('back_to_login') }}
        </a>
    </div>
@endsection
