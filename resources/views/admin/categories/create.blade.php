@extends('layouts.app')

@section('content')
    <div class="row">
        <div class="col-xl">
            <div class="card mb-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">{{ __('create_category') }}</h5>
                </div>
                <div class="card-body">
                    @include('admin.categories.form', [
                        'method' => 'post',
                        'url' => route('admin.categories.store'),
                    ])
                </div>
            </div>
        </div>
    </div>
@endsection
