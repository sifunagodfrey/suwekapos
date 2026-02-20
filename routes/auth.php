<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Auth;
use App\Http\Controllers\Auth\LoginController;

/*
|--------------------------------------------------------------------------
| Authentication Routes
|--------------------------------------------------------------------------
|
| Homepage (/) acts as login page.
| If authenticated → redirect to dashboard.
| If guest → show login form.
|
*/

// -------------------
// Homepage (Login)
// -------------------
Route::get('/', function () {

    if (Auth::check()) {
        return redirect()->route('admin.dashboard');
    }

    return app(LoginController::class)->show();

})->name('home');


// -------------------
// Guest Routes
// -------------------
Route::middleware('guest')->group(function () {

    Route::get('/login', [LoginController::class, 'show'])
        ->name('login');

    Route::post('/login', [LoginController::class, 'login'])
        ->name('login.attempt');
});


// -------------------
// Logout Route
// -------------------
Route::post('/logout', [LoginController::class, 'logout'])
    ->middleware('auth')
    ->name('logout');