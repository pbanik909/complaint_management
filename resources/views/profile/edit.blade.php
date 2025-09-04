 @extends('layouts.app')

 @section('content')
     <div class="row">
         <div class="col-xl">
             {{-- Profile Info --}}
             <div class="card mb-4">
                 <div class="card-header d-flex justify-content-between align-items-center">
                     <h5 class="mb-0">Profile Information</h5>
                 </div>
                 <div class="card-body">
                     <form class="row" action="{{ route('profile.update') }}" method="POST">
                         @csrf
                         @method('PATCH')
                         <div class="mb-3 col-lg-6">
                             <label for="name" class="form-label">Name</label>
                             <input type="text" class="form-control" id="name" name="name"
                                 placeholder="Enter your name" value="{{ old('name') ?? $user->name }}" />
                             <x-input-error name="name" />
                         </div>

                         <div class="mb-3 col-lg-6">
                             <label for="email" class="form-label">Email</label>
                             <input type="text" class="form-control" id="email" name="email"
                                 placeholder="Enter your email" value="{{ old('email') ?? $user->email }}" />
                             <x-input-error name="email" />
                         </div>

                         <div>
                             <button type="submit" class="btn btn-primary">Save</button>
                         </div>
                     </form>
                 </div>
             </div>

             {{-- Password Reset --}}
             <div class="card mb-4">
                 <div class="card-header d-flex justify-content-between align-items-center">
                     <h5 class="mb-0">Update Password</h5>
                 </div>
                 <div class="card-body">
                     <form class="row" action="{{ route('password.update') }}" method="POST">
                         @csrf
                         @method('put')
                         <div class="mb-3 col-lg-12">
                             <label for="current_password" class="form-label">Current Password</label>
                             <input type="password" class="form-control" id="current_password" name="current_password"
                                 value="{{ old('current_password') }}" />
                             <x-input-error name="current_password" />
                         </div>

                        <div class="mb-3 col-lg-12">
                             <label for="password" class="form-label">New Password</label>
                             <input type="password" class="form-control" id="password" name="password"
                                 value="{{ old('password') }}" />
                             <x-input-error name="password" />
                         </div>

                        <div class="mb-3 col-lg-12">
                             <label for="password_confirmation" class="form-label">New Password</label>
                             <input type="password" class="form-control" id="password_confirmation" name="password_confirmation"
                                 value="{{ old('password_confirmation') }}" />
                             <x-input-error name="password_confirmation" />
                         </div>

                         <div>
                             <button type="submit" class="btn btn-primary">Save</button>
                         </div>
                     </form>
                 </div>
             </div>
         </div>
     </div>
 @endsection
