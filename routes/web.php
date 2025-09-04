<?php

use Illuminate\Support\Facades\App;
use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Cookie;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Session;
use App\Http\Controllers\StaffController;
use App\Http\Controllers\CommentController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\ComplaintController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\DepartmentController;
use App\Http\Controllers\Admin\ComplaintController as AdminComplaintController;

Route::get('/', fn() => view('home'))->name('home');
Route::get('/complaints', [ComplaintController::class, 'complaints'])->name('complaints');

Route::get('/link-storage', function () {
    Artisan::call('storage:link');
    return redirect()->route('home')->with('success', 'Storage linked successfully');
});

// students routes
Route::middleware(['auth', 'role:student'])->group(function () {
    Route::get('/dashboard', DashboardController::class)->name('dashboard');


    // complaints
    Route::patch('complaints/{complaint}/rate', [ComplaintController::class, 'rate'])
        ->name('complaints.rate');
    Route::get('my-complaints', [ComplaintController::class, 'index'])->name('complaints.index');
    Route::get('complaints/create', [ComplaintController::class, 'create'])->name('complaints.create');
    Route::post('complaints', [ComplaintController::class, 'store'])->name('complaints.store');
    Route::delete('complaints/{complaint}', [ComplaintController::class, 'destroy'])->name('complaints.destroy');
});

Route::get('/complaints/{complaint}', [ComplaintController::class, 'show'])->name('complaints.show');

// admin routes
Route::prefix('/admin')->name('admin.')->middleware(['auth', 'role:admin'])->group(function () {
    Route::get('/', fn() => redirect()->route('admin.dashboard'));

    Route::get('/dashboard', DashboardController::class)->name('dashboard');

    Route::resource('/categories', CategoryController::class)->except(['show']);
    Route::resource('/departments', DepartmentController::class)->except(['show']);

    Route::get('/complaints', [AdminComplaintController::class, 'index'])->name('complaints.index');
    Route::get('complaints/create', [ComplaintController::class, 'create'])->name('complaints.create');
    Route::post('complaints', [ComplaintController::class, 'store'])->name('complaints.store');
    Route::patch('/complaints/{complaint}/status', [AdminComplaintController::class, 'update_status'])->name('complaints.update.status');
    Route::patch('/complaints/{complaint}/assign', [AdminComplaintController::class, 'assign'])->name('complaints.update.assign');

    Route::resource('/staffs', StaffController::class)->except(['show', 'edit', 'update']);
});



Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');

    Route::name('complaints.')->group(function () {
        Route::post('/complaints/{complaint}/comments', [CommentController::class, 'store'])->name('comments.store');
    });
});

Route::get('lang/{locale}', function ($locale) {
    if (! in_array($locale, ['en', 'bn'])) {
        abort(400);
    }

    session()->put('locale', $locale);

    return redirect()->back();
})->name('lang.switch');

require __DIR__ . '/auth.php';
