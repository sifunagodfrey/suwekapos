@extends('layouts.frontend')

@section('content')

    {{-- -------------------
    Hero Section
    -------------------- --}}
    <section class="py-5 bg-light text-center">
        <div class="container">
            <h1 class="fw-bold display-5 mb-3">
                Powerful Features
            </h1>
            <p class="text-muted mb-0">
                Designed for every role in your business — from Super Admin to Cashier.
            </p>
        </div>
    </section>


    {{-- =====================================================
    SUPER ADMIN
    ===================================================== --}}
    <section class="py-5 bg-white">
        <div class="container">

            <div class="text-center mb-5">
                <h2 class="fw-bold">Super Admin Interface</h2>
                <p class="text-muted">Full platform control.</p>
            </div>

            <div class="row g-4">

                {{-- Dashboard --}}
                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-4">
                            <div class="mb-3 text-primary fs-3">
                                <i class="fa-solid fa-chart-line"></i>
                            </div>
                            <h5 class="fw-semibold">Advanced Dashboard</h5>
                            <p class="text-muted small mb-0">
                                Overview analytics, multi-store performance, revenue summary and system alerts.
                            </p>
                        </div>
                    </div>
                </div>

                {{-- Sales & POS --}}
                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-4">
                            <div class="mb-3 text-primary fs-3">
                                <i class="fa-solid fa-cash-register"></i>
                            </div>
                            <h5 class="fw-semibold">Sales & POS</h5>
                            <p class="text-muted small mb-0">
                                POS, invoices, returns, quotations, coupons, gift cards and discounts.
                            </p>
                        </div>
                    </div>
                </div>

                {{-- Inventory --}}
                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-4">
                            <div class="mb-3 text-primary fs-3">
                                <i class="fa-solid fa-boxes-stacked"></i>
                            </div>
                            <h5 class="fw-semibold">Inventory Management</h5>
                            <p class="text-muted small mb-0">
                                Products, variants, stock adjustment, transfer, warehouses and barcode printing.
                            </p>
                        </div>
                    </div>
                </div>

                {{-- Finance --}}
                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-4">
                            <div class="mb-3 text-primary fs-3">
                                <i class="fa-solid fa-coins"></i>
                            </div>
                            <h5 class="fw-semibold">Finance & Accounting</h5>
                            <p class="text-muted small mb-0">
                                Expenses, income, balance sheet, trial balance, cash flow and tax reports.
                            </p>
                        </div>
                    </div>
                </div>

                {{-- HRM --}}
                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-4">
                            <div class="mb-3 text-primary fs-3">
                                <i class="fa-solid fa-users"></i>
                            </div>
                            <h5 class="fw-semibold">Human Resource Management</h5>
                            <p class="text-muted small mb-0">
                                Employees, attendance, payroll, leaves, holidays and shift management.
                            </p>
                        </div>
                    </div>
                </div>

                {{-- User Management --}}
                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-4">
                            <div class="mb-3 text-primary fs-3">
                                <i class="fa-solid fa-user-shield"></i>
                            </div>
                            <h5 class="fw-semibold">Roles & Permissions</h5>
                            <p class="text-muted small mb-0">
                                Full RBAC control with user management and granular permissions.
                            </p>
                        </div>
                    </div>
                </div>

            </div>

        </div>
    </section>


    {{-- =====================================================
    STORE MANAGER
    ===================================================== --}}
    <section class="py-5 bg-light">
        <div class="container">

            <div class="text-center mb-5">
                <h2 class="fw-bold">Store Manager Interface</h2>
                <p class="text-muted">
                    Operational control without system-level configuration.
                </p>
            </div>

            <div class="row g-4">

                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-4">
                            <div class="mb-3 text-primary fs-3">
                                <i class="fa-solid fa-store"></i>
                            </div>
                            <h5 class="fw-semibold">Store Dashboard</h5>
                            <p class="text-muted small mb-0">
                                Daily sales overview, stock alerts and store-level performance insights.
                            </p>
                        </div>
                    </div>
                </div>

                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-4">
                            <div class="mb-3 text-primary fs-3">
                                <i class="fa-solid fa-box"></i>
                            </div>
                            <h5 class="fw-semibold">Inventory Control</h5>
                            <p class="text-muted small mb-0">
                                Manage products, stock transfer and purchase orders efficiently.
                            </p>
                        </div>
                    </div>
                </div>

            </div>

        </div>
    </section>


    {{-- =====================================================
    CASHIER
    ===================================================== --}}
    <section class="py-5 bg-white">
        <div class="container text-center mb-5">
            <h2 class="fw-bold">Cashier Interface</h2>
            <p class="text-muted">
                Speed-focused selling experience.
            </p>
        </div>

        <div class="container">
            <div class="row g-4 justify-content-center">

                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm rounded-4 h-100">
                        <div class="card-body p-4 text-center">
                            <div class="mb-3 text-primary fs-3">
                                <i class="fa-solid fa-bolt"></i>
                            </div>
                            <h5 class="fw-semibold">Fast POS</h5>
                            <p class="text-muted small mb-0">
                                Quick billing, returns and real-time sales tracking.
                            </p>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </section>

@endsection