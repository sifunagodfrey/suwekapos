@extends('layouts.frontend')

@section('content')

    <div class="container-fluid min-vh-100">
        <div class="row min-vh-100">

            {{-- Left Branding --}}
            <div class="col-lg-6 d-none d-lg-flex align-items-center justify-content-center bg-dark text-white p-5">
                <div class="text-center" style="max-width: 500px;">
                    <h1 class="fw-bold display-4 mb-4">
                        Suweka POS
                    </h1>

                    <p class="lead mb-4">
                        Smart. Powerful. Scalable.
                    </p>

                    <hr class="w-25 mx-auto mb-4">

                    <p>
                        Manage inventory, sales, customers and finance —
                        all in one modern, enterprise-ready POS platform.
                    </p>
                </div>
            </div>

            {{-- Right Login --}}
            <div class="col-lg-6 d-flex align-items-center justify-content-center bg-light">

                <div class="w-100 px-4" style="max-width: 420px;">

                    <div class="card shadow rounded-4 border-0">
                        <div class="card-body p-5">

                            <div class="text-center mb-4">
                                <h4 class="fw-bold mb-2">
                                    Welcome Back
                                </h4>
                                <p class="text-muted small mb-0">
                                    Sign in to continue to your dashboard
                                </p>
                            </div>

                            {{-- Success Message --}}
                            @if (session('success'))
                                <div class="alert alert-success">
                                    {{ session('success') }}
                                </div>
                            @endif

                            {{-- Validation Errors --}}
                            @if ($errors->any())
                                <div class="alert alert-danger">
                                    {{ $errors->first() }}
                                </div>
                            @endif

                            <form method="POST" action="{{ route('login.attempt') }}">
                                @csrf

                                {{-- Email --}}
                                <div class="mb-3">
                                    <label class="form-label small">
                                        Email Address
                                    </label>
                                    <input type="email" name="email" value="{{ old('email') }}"
                                        class="form-control form-control-lg rounded-3 @error('email') is-invalid @enderror"
                                        placeholder="Enter your email" required autofocus>
                                </div>

                                {{-- Password --}}
                                <div class="mb-3">
                                    <label class="form-label small">
                                        Password
                                    </label>
                                    <input type="password" name="password"
                                        class="form-control form-control-lg rounded-3 @error('password') is-invalid @enderror"
                                        placeholder="Enter your password" required>
                                </div>

                                {{-- Remember --}}
                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" name="remember" value="1"
                                            id="remember" {{ old('remember') ? 'checked' : '' }}>
                                        <label class="form-check-label small" for="remember">
                                            Remember me
                                        </label>
                                    </div>

                                    <a href="#" class="small text-decoration-none">
                                        Forgot password?
                                    </a>
                                </div>

                                {{-- Submit --}}
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary btn-lg rounded-3">
                                        Login
                                    </button>
                                </div>

                            </form>

                        </div>
                    </div>

                    <div class="text-center mt-4 small text-muted">
                        © {{ date('Y') }} Suweka POS. All rights reserved.
                    </div>

                </div>

            </div>

        </div>
    </div>

@endsection