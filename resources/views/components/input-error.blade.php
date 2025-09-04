@props(['name' => ''])

@error($name)
    <span class="form-text text-danger">{{ $message }}</span>
@enderror
