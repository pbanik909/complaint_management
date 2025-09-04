<?php

namespace App\Helpers;

class Toast
{
    public function success(string $message)
    {
        session()->flash('success', $message);
    }

    public function error(string $message)
    {
        session()->flash('error', $message);
    }
}