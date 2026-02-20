<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

/*
|--------------------------------------------------------------------------
| CheckPermission Middleware
|--------------------------------------------------------------------------
|
| This middleware checks if the authenticated user has a specific permission.
|
| It checks:
| 1. Direct user permission
| 2. Permission via assigned roles
|
| Related Files:
| - app/Models/User.php (hasPermission method)
| - app/Models/Auth/SuPermission.php
| - su_model_has_permissions table
| - su_role_has_permissions table
|
| Usage:
| ->middleware('permission:sales.view')
|
|--------------------------------------------------------------------------
*/

class CheckPermission
{
    public function handle(Request $request, Closure $next, string $permission)
{
    if (!Auth::check()) {
        return redirect()->route('login');
    }

    /** @var \App\Models\User $user */
    $user = Auth::user();

    if (!$user->hasPermission($permission)) {
        abort(403, 'Unauthorized access.');
    }

    return $next($request);
}
}