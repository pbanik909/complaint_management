@props(['columns', 'resources', 'editRouteName', 'deleteRouteName'])

<table class="table">
    <thead>
        <tr>
            @foreach ($columns as $column)
                <th>{{ $column['label'] }}</th>
            @endforeach
            <th>Actions</th>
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
                        <a href="{{ route($editRouteName, $resource->uuid) }}" class="btn btn-sm btn-secondary">
                            <i class='bx bx-edit'></i>
                        </a>

                        <form action="{{ route($deleteRouteName, $resource->uuid) }}" method="POST">
                            @csrf

                            @method('DELETE')
                            <button data-confirm-delete type="submit" class="btn btn-sm btn-danger">
                                <i class="bx bx-trash"></i>
                            </button>
                        </form>
                    </div>
                    {{-- <div class="dropdown">
                        <button type="button" class="btn p-0 dropdown-toggle hide-arrow" data-bs-toggle="dropdown">
                            <i class="bx bx-dots-vertical-rounded"></i>
                        </button>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="{{ route($editRouteName, $resource->uuid) }}">
                                <i class="bx bx-edit-alt me-1"></i> Edit
                            </a>
                            <form action="{{ route($deleteRouteName, $resource->uuid) }}" method="POST">
                                @csrf
                                @method('DELETE')
                                <button onclick="return confirm('Are you sure?')" type="submit" class="dropdown-item">
                                    <i class="bx bx-trash me-1"></i> Delete
                                </button>
                            </form>
                        </div>
                    </div> --}}
                </td>
            </tr>
        @endforeach
    </tbody>
</table>

@if ($resources->hasPages())
    <div class="mt-3">
        {{ $resources->links() }}
    </div>
@endif
