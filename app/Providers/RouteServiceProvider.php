<?php

namespace App\Providers;

use Illuminate\Support\Facades\Route;
use Illuminate\Foundation\Support\Providers\RouteServiceProvider as ServiceProvider;

class RouteServiceProvider extends ServiceProvider
{
    /**
     * Where to redirect users after login.
     */
    public const HOME = '/admin/dashboard';

    public function boot(): void
    {
        $this->routes(function () {

            // -------------------
            // Public Frontend Routes
            // -------------------
            Route::middleware('web')
                ->group(base_path('routes/frontend.php'));

            // -------------------
            // Authentication Routes
            // -------------------
            Route::middleware('web')
                ->group(base_path('routes/auth.php'));

            // -------------------
            // Protected Application Routes
            // -------------------
            Route::middleware(['web', 'auth'])
                ->prefix('admin')
                ->group(function () {

                    Route::view('/dashboard', 'admin.dashboard')
                        ->name('admin.dashboard');

                    // You will add:
                    // sales.php
                    // inventory.php
                    // finance.php
                    // hrm.php
                    // reports.php
                });
        });
    }
}