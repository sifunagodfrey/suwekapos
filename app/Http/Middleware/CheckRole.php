<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

/*
|--------------------------------------------------------------------------
| CheckRole Middleware
|--------------------------------------------------------------------------
|
| This middleware checks if the authenticated user has a specific role.
|
| Related Files:
| - app/Models/User.php (hasRole method)
| - app/Models/Auth/SuRole.php
| - su_model_has_roles table
|
| Usage:
| ->middleware('role:super-admin')
|
|--------------------------------------------------------------------------
*/

class CheckRole
{
    public function handle(Request $request, Closure $next, string $role)
{
    if (!Auth::check()) {
        return redirect()->route('login');
    }

    /** @var \App\Models\User $user */
    $user = Auth::user();

    if (!$user->hasRole($role)) {
        abort(403, 'Unauthorized access.');
    }

    return $next($request);
}
}