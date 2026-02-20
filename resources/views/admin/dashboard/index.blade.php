@extends('admin.layouts.admin')

@section('title', 'Dashboard')

@section('page-header')
    {{-- -------------------
    | Page Header
    -------------------- --}}
    <div class="d-flex justify-content-between align-items-center">
        <div>
            <h4 class="fw-bold mb-1">Dashboard</h4>
            <p class="text-muted mb-0">Welcome back, {{ auth()->user()->name ?? 'Admin' }}</p>
        </div>

        <div>
            <button class="btn btn-primary rounded-3">
                <i class="fas fa-plus me-2"></i> Add New
            </button>
        </div>
    </div>
@endsection

@section('content')

    {{-- =========================
    Stats Cards
    ========================== --}}
    <div class="row g-4 mb-4">

        <div class="col-xl-3 col-md-6">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <small class="text-muted">Total Sales</small>
                            <h5 class="fw-bold mb-1">KES 48,988,078</h5>
                            <span class="badge bg-success-subtle text-success">
                                +22%
                            </span>
                        </div>
                        <div class="bg-primary-subtle text-primary p-3 rounded-3">
                            <i class="fas fa-chart-line"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <small class="text-muted">Total Purchases</small>
                            <h5 class="fw-bold mb-1">KES 24,145,789</h5>
                            <span class="badge bg-success-subtle text-success">
                                +12%
                            </span>
                        </div>
                        <div class="bg-success-subtle text-success p-3 rounded-3">
                            <i class="fas fa-shopping-cart"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <small class="text-muted">Total Expenses</small>
                            <h5 class="fw-bold mb-1">KES 8,980,097</h5>
                            <span class="badge bg-danger-subtle text-danger">
                                -8%
                            </span>
                        </div>
                        <div class="bg-danger-subtle text-danger p-3 rounded-3">
                            <i class="fas fa-wallet"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <small class="text-muted">Profit</small>
                            <h5 class="fw-bold mb-1">KES 8,458,798</h5>
                            <span class="badge bg-success-subtle text-success">
                                +35%
                            </span>
                        </div>
                        <div class="bg-warning-subtle text-warning p-3 rounded-3">
                            <i class="fas fa-coins"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </div>


    {{-- =========================
    Sales & Low Stock
    ========================== --}}
    <div class="row g-4 mb-4">

        {{-- Top Selling Products --}}
        <div class="col-lg-6">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-header bg-white border-0 d-flex justify-content-between align-items-center">
                    <h6 class="fw-bold mb-0">Top Selling Products</h6>
                    <a href="#" class="text-decoration-none small">View All</a>
                </div>
                <div class="card-body">

                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <div>
                            <strong>Charger Cable</strong>
                            <div class="small text-muted">247+ Sales</div>
                        </div>
                        <span class="badge bg-success-subtle text-success">+25%</span>
                    </div>

                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <div>
                            <strong>Apple Airpods 2</strong>
                            <div class="small text-muted">300+ Sales</div>
                        </div>
                        <span class="badge bg-success-subtle text-success">+18%</span>
                    </div>

                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <strong>Vacuum Cleaner</strong>
                            <div class="small text-muted">225+ Sales</div>
                        </div>
                        <span class="badge bg-danger-subtle text-danger">-12%</span>
                    </div>

                </div>
            </div>
        </div>

        {{-- Low Stock Products --}}
        <div class="col-lg-6">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-header bg-white border-0 d-flex justify-content-between align-items-center">
                    <h6 class="fw-bold mb-0 text-danger">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        Low Stock Products
                    </h6>
                    <a href="#" class="text-decoration-none small">View All</a>
                </div>
                <div class="card-body">

                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span>Dell XPS 13</span>
                        <span class="badge bg-danger">8 left</span>
                    </div>

                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span>Vacuum Robot</span>
                        <span class="badge bg-danger">14 left</span>
                    </div>

                    <div class="d-flex justify-content-between align-items-center">
                        <span>Levi's Jacket</span>
                        <span class="badge bg-warning text-dark">12 left</span>
                    </div>

                </div>
            </div>
        </div>

    </div>


    {{-- =========================
    Recent Sales Table
    ========================== --}}
    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-header bg-white border-0 d-flex justify-content-between align-items-center">
            <h6 class="fw-bold mb-0">Recent Sales</h6>
            <a href="#" class="text-decoration-none small">View All</a>
        </div>
        <div class="card-body p-0">

            <div class="table-responsive">
                <table class="table align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Product</th>
                            <th>Category</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th class="text-end">Amount</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Apple Watch Series 9</td>
                            <td>Electronics</td>
                            <td>Today</td>
                            <td><span class="badge bg-primary">Processing</span></td>
                            <td class="text-end">KES 640</td>
                        </tr>
                        <tr>
                            <td>Gold Bracelet</td>
                            <td>Fashion</td>
                            <td>Today</td>
                            <td><span class="badge bg-danger">Cancelled</span></td>
                            <td class="text-end">KES 126</td>
                        </tr>
                        <tr>
                            <td>Yeti Rambler</td>
                            <td>Sports</td>
                            <td>12 Jan 2026</td>
                            <td><span class="badge bg-success">Completed</span></td>
                            <td class="text-end">KES 65</td>
                        </tr>
                    </tbody>
                </table>
            </div>

        </div>
    </div>

@endsection