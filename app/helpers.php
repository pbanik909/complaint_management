<?php

use App\Helpers\Toast;
use Illuminate\Support\Facades\Auth;

function toast()
{
    return new Toast();
}

function get_user_redirect_url()
{
    $user_role = Auth::user()->role;

    $redirect_urls = [
        'student' => route('dashboard'),
        'admin' => route('admin.dashboard'),
    ];

    return $redirect_urls[$user_role];
}

function is_admin()
{
    return auth()->check() ? auth()->user()->role == 'admin' : false;
}
