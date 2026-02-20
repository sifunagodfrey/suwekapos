<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Auth\LoginController;

/*
|--------------------------------------------------------------------------
| Public Routes
|--------------------------------------------------------------------------
|
| Homepage is Login
|
*/

Route::get('/', [LoginController::class, 'show'])
    ->name('home');

Route::view('/pricing', 'frontend.pages.pricing')
    ->name('pricing');

Route::view('/features', 'frontend.pages.features')
    ->name('features');

Route::view('/terms-and-conditions', 'frontend.pages.terms')
    ->name('terms');

Route::view('/contact-us', 'frontend.pages.contact')
    ->name('contact');