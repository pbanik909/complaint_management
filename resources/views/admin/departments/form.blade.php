<form class="row" action="{{ $url }}" method="POST">
    @csrf
    @method($method)

    <div class="mb-3 col-6">
        <label class="form-label" for="name">{{ __('name') }}</label>
        <input type="text" class="form-control" id="name" name="name" 
            placeholder="{{ __('enter_department_name') }}"
            value="{{ $resource['name'] ?? old('name') }}" />
        <x-input-error name="name" />
    </div>

    <div class="mb-3 col-6">
        <label class="form-label" for="description">{{ __('description') }}</label>
        <textarea id="description" class="form-control" name="description" 
            placeholder="{{ __('enter_description') }}">{{ $resource['description'] ?? old('description') }}</textarea>
    </div>

    <div>
        <button type="submit" class="btn btn-primary">{{ __('save') }}</button>
    </div>
</form>
