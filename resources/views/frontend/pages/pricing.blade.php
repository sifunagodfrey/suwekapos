@extends('layouts.frontend')

@section('content')

    {{-- -------------------
    // Hero Section
    // ------------------- --}}
    <section class="py-5 bg-light text-center">
        <div class="container">
            <h1 class="fw-bold display-5 mb-3">
                Pricing Plans
            </h1>
            <p class="text-muted mb-0">
                Simple, transparent pricing for businesses of all sizes.
            </p>
        </div>
    </section>


    {{-- -------------------
    // Pricing Cards
    // ------------------- --}}
    <section class="py-5 bg-white">
        <div class="container">

            <div class="row g-4">

                {{-- =========================
                Starter Plan
                ========================== --}}
                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-5 d-flex flex-column">

                            <h5 class="fw-semibold mb-3">
                                Starter
                            </h5>

                            <h2 class="fw-bold mb-3">
                                KES 2,999
                                <span class="fs-6 text-muted fw-normal">/month</span>
                            </h2>

                            <p class="text-muted mb-4">
                                Perfect for small retail shops getting started.
                            </p>

                            <ul class="list-unstyled mb-4">
                                <li class="mb-2">✔ Inventory Management</li>
                                <li class="mb-2">✔ Sales Tracking</li>
                                <li class="mb-2">✔ Basic Reports</li>
                                <li class="mb-2">✔ 1 Store Location</li>
                            </ul>

                            <div class="mt-auto">
                                <a href="#" class="btn btn-outline-primary w-100 rounded-3">
                                    Get Started
                                </a>
                            </div>

                        </div>
                    </div>
                </div>


                {{-- =========================
                Business Plan (Highlighted)
                ========================== --}}
                <div class="col-lg-4">
                    <div class="card border-primary shadow rounded-4 h-100">
                        <div class="card-body p-5 d-flex flex-column">

                            <div class="mb-2">
                                <span class="badge bg-primary">
                                    Most Popular
                                </span>
                            </div>

                            <h5 class="fw-semibold mb-3">
                                Business
                            </h5>

                            <h2 class="fw-bold mb-3">
                                KES 6,999
                                <span class="fs-6 text-muted fw-normal">/month</span>
                            </h2>

                            <p class="text-muted mb-4">
                                Ideal for growing businesses with multiple staff.
                            </p>

                            <ul class="list-unstyled mb-4">
                                <li class="mb-2">✔ Everything in Starter</li>
                                <li class="mb-2">✔ Multi-User Access</li>
                                <li class="mb-2">✔ Advanced Reports</li>
                                <li class="mb-2">✔ 3 Store Locations</li>
                            </ul>

                            <div class="mt-auto">
                                <a href="#" class="btn btn-primary w-100 rounded-3">
                                    Choose Business
                                </a>
                            </div>

                        </div>
                    </div>
                </div>


                {{-- =========================
                Enterprise Plan
                ========================== --}}
                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-5 d-flex flex-column">

                            <h5 class="fw-semibold mb-3">
                                Enterprise
                            </h5>

                            <h2 class="fw-bold mb-3">
                                Custom
                            </h2>

                            <p class="text-muted mb-4">
                                Tailored solutions for large organizations.
                            </p>

                            <ul class="list-unstyled mb-4">
                                <li class="mb-2">✔ Unlimited Locations</li>
                                <li class="mb-2">✔ Dedicated Support</li>
                                <li class="mb-2">✔ Custom Integrations</li>
                                <li class="mb-2">✔ SLA Agreement</li>
                            </ul>

                            <div class="mt-auto">
                                <a href="#" class="btn btn-outline-primary w-100 rounded-3">
                                    Contact Sales
                                </a>
                            </div>

                        </div>
                    </div>
                </div>

            </div>

        </div>
    </section>

@endsection