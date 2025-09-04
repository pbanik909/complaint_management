@extends('layouts.app')

@section('content')
    <div class="row">
        <div class="col-xl">
            <div class="card mb-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">{{ __('edit_department') }}</h5>
                </div>
                <div class="card-body">
                    @include('admin.departments.form', [
                        'method' => 'put',
                        'url' => route('admin.departments.update', $department->uuid),
                        'resource' => $department,
                    ])
                </div>
            </div>
        </div>
    </div>
@endsection
