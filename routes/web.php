<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes Loader
|--------------------------------------------------------------------------
|
| This file loads all application route files.
| It replaces the default welcome route.
|
| Related Files:
| - routes/frontend.php
| - routes/auth.php
| - routes/admin.php
| - routes/sales.php
| - routes/inventory.php
| - routes/finance.php
| - routes/hrm.php
| - routes/reports.php
|
|--------------------------------------------------------------------------
*/

// -------------------
// Public Routes
// -------------------
require __DIR__ . '/frontend.php';
require __DIR__ . '/auth.php';

// -------------------
// Protected Routes (Require Auth)
// -------------------
Route::middleware(['web', 'auth'])->prefix('manage')->group(function () {

    require __DIR__ . '/admin.php';
    require __DIR__ . '/sales.php';
    require __DIR__ . '/inventory.php';
    require __DIR__ . '/finance.php';
    require __DIR__ . '/hrm.php';
    require __DIR__ . '/reports.php';

});