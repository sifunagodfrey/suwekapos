<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Validation\ValidationException;

class LoginController extends Controller
{
    // -------------------
    // Show Login Form
    // -------------------
    public function show()
    {
        return view('auth.login');
    }

    // -------------------
    // Handle Login
    // -------------------
    public function login(Request $request)
    {
        // -------------------
        // Validate Request
        // -------------------
        $validated = $request->validate([
            'email'    => ['required', 'email'],
            'password' => ['required'],
        ]);

        // -------------------
        // Attempt Authentication
        // -------------------
        $credentials = [
            'email'    => $validated['email'],
            'password' => $validated['password'],
            'status'   => 'active',
        ];

        if (! Auth::attempt($credentials, $request->boolean('remember'))) {

            throw ValidationException::withMessages([
                'email' => 'Invalid login credentials.',
            ]);
        }

        // -------------------
        // Regenerate Session
        // -------------------
        $request->session()->regenerate();

        // -------------------
        // Redirect After Login
        // -------------------
        return $this->redirectToDashboard();
    }

    // -------------------
    // Role-Based Redirect
    // -------------------
    protected function redirectToDashboard()
    {
        $user = Auth::user();

        // Example future role logic:
        // if ($user->hasRole('cashier')) {
        //     return redirect()->route('pos.index');
        // }

        // Default → Admin Dashboard
        return redirect()->route('admin.dashboard');
    }

    // -------------------
    // Logout
    // -------------------
    public function logout(Request $request)
    {
        Auth::logout();

        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('home');
    }
}