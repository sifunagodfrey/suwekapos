<?php

use Illuminate\Support\Facades\Route;

// -------------------
// Admin Dashboard
// -------------------

Route::middleware(['auth'])->group(function () {

    Route::get('/dashboard', function () {
        return view('admin.dashboard.index');
    })->name('admin.dashboard');

});