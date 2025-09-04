@php
    $columns = [
        [
            'label' => __('id'),
            'db_column_name' => 'id',
        ],
        [
            'label' => __('name'),
            'db_column_name' => 'name',
        ],
        [
            'label' => __('description'),
            'db_column_name' => 'description',
        ],
    ];
@endphp

@extends('layouts.app')

@section('content')
    <!-- Basic Bootstrap Table -->
    <div class="card">
        <div class="card-header d-flex align-items-center">
            <div>
                <a href="{{ route('admin.categories.create') }}" class="btn btn-primary">
                    <i class="menu-icon tf-icons bx bx-plus"></i>
                    {{ __('create_category') }}
                </a>
            </div>
        </div>
        <div class="card-body">
            <div class="table-responsive text-nowrap">
                <x-table :columns="$columns" :resources="$categories" editRouteName="admin.categories.edit"
                    deleteRouteName="admin.categories.destroy" />
            </div>
        </div>
    </div>
    <!--/ Basic Bootstrap Table -->
@endsection
