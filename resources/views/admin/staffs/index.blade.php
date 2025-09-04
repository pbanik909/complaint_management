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
            'label' => __('email'),
            'db_column_name' => 'email',
        ],
    ];
@endphp

@extends('layouts.app')

@section('content')
    <!-- Basic Bootstrap Table -->
    <div class="card">
        <div class="card-header d-flex align-items-center">
            <div>
                <a href="{{ route('admin.staffs.create') }}" class="btn btn-primary">
                    <i class="menu-icon tf-icons bx bx-plus"></i>
                    {{ __('staffs') }}
                </a>
            </div>
        </div>
        <div class="card-body">
            <div class="table-responsive text-nowrap">
                @php
                    $resources = $staffs;
                @endphp
                <table class="table">
                    <thead>
                        <tr>
                            @foreach ($columns as $column)
                                <th>{{ $column['label'] }}</th>
                            @endforeach
                            <th>{{ __('actions') }}</th>
                        </tr>
                    </thead>
                    <tbody class="table-border-bottom-0">
                        @foreach ($resources as $resource)
                            <tr>
                                @foreach ($columns as $column)
                                    <td>
                                        {{ data_get($resource, $column['db_column_name'], 'N/A') }}
                                    </td>
                                @endforeach
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <form action="{{ route('admin.staffs.destroy', ['staff' => $resource->id]) }}"
                                            method="POST">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" data-confirm-delete class="btn btn-sm btn-danger">
                                                <i class="bx bx-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <!--/ Basic Bootstrap Table -->
@endsection
