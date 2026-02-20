{{-- -------------------
| Admin Topbar
-------------------- --}}
<nav class="navbar navbar-expand-lg bg-white border-bottom px-4" style="height: 60px;">

    <div class="container-fluid p-0">

        {{-- Sidebar Toggle (Mobile Only) --}}
        <button class="btn btn-outline-secondary d-lg-none me-3" id="sidebarToggle" type="button">
            <i class="fas fa-bars"></i>
        </button>

        {{-- Search --}}
        <form class="d-none d-md-flex me-auto" role="search">
            <div class="input-group input-group-sm">
                <span class="input-group-text bg-light border-0">
                    <i class="fas fa-search text-muted"></i>
                </span>
                <input type="search" class="form-control bg-light border-0" placeholder="Search..." aria-label="Search">
            </div>
        </form>

        {{-- Right Side --}}
        <ul class="navbar-nav ms-auto align-items-center gap-2">

            {{-- Quick Actions --}}
            <li class="nav-item d-none d-md-block">
                <button class="btn btn-primary btn-sm rounded-3">
                    <i class="fas fa-plus me-1"></i>
                    New Record
                </button>
            </li>

            {{-- Notifications --}}
            <li class="nav-item dropdown">
                <button class="btn btn-light btn-sm position-relative" data-bs-toggle="dropdown" aria-expanded="false">

                    <i class="fas fa-bell"></i>

                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                        3
                    </span>
                </button>

                <div class="dropdown-menu dropdown-menu-end shadow border-0 p-0" style="width: 300px;">

                    <div class="dropdown-header fw-semibold border-bottom py-2">
                        Notifications
                    </div>

                    <a href="#" class="dropdown-item small py-2">
                        New Sale Created
                    </a>

                    <a href="#" class="dropdown-item small py-2">
                        Stock Low Alert
                    </a>

                    <div class="dropdown-divider"></div>

                    <a href="#" class="dropdown-item text-center small">
                        View All
                    </a>
                </div>
            </li>

            {{-- User Dropdown --}}
            <li class="nav-item dropdown">

                <a class="nav-link dropdown-toggle d-flex align-items-center gap-2" href="#" role="button"
                    data-bs-toggle="dropdown" aria-expanded="false">

                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center"
                        style="width:32px; height:32px; font-size:14px;">
                        {{ strtoupper(substr(auth()->user()->name ?? 'A', 0, 1)) }}
                    </div>

                    <span class="d-none d-md-inline fw-medium">
                        {{ auth()->user()->name ?? 'Admin' }}
                    </span>
                </a>

                <ul class="dropdown-menu dropdown-menu-end shadow border-0">

                    <li>
                        <a class="dropdown-item" href="#">
                            <i class="fas fa-user me-2 text-muted"></i>
                            Profile
                        </a>
                    </li>

                    <li>
                        <a class="dropdown-item" href="#">
                            <i class="fas fa-cog me-2 text-muted"></i>
                            Settings
                        </a>
                    </li>

                    <li>
                        <hr class="dropdown-divider">
                    </li>

                    <li>
                        <form method="POST" action="{{ route('logout') }}">
                            @csrf
                            <button type="submit" class="dropdown-item text-danger">
                                <i class="fas fa-sign-out-alt me-2"></i>
                                Logout
                            </button>
                        </form>
                    </li>

                </ul>

            </li>

        </ul>

    </div>

</nav>