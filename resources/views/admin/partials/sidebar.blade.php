{{-- -------------------
| Admin Sidebar
-------------------- --}}
<aside id="adminSidebar" class="bg-white border-end position-fixed top-0 start-0 vh-100 d-flex flex-column"
    style="width:270px; z-index:1030; overflow:hidden;">

    {{-- Logo --}}
    <div class="p-3 border-bottom">
        <a href="{{ route('admin.dashboard') }}" class="text-decoration-none">
            <h5 class="fw-bold text-primary mb-0">
                {{ config('app.name') }}
            </h5>
            <small class="text-muted">Admin Panel</small>
        </a>
    </div>

    {{-- Navigation --}}
    <div class="grow px-2 py-3" style="overflow-y:auto; scrollbar-width:none;">
        <ul class="nav flex-column small">

            {{-- ================= DASHBOARD ================= --}}
            <li class="nav-item section-divider">
                <a href="{{ route('admin.dashboard') }}"
                    class="nav-link fw-semibold {{ request()->routeIs('admin.dashboard') ? 'active' : 'text-dark' }}">
                    Dashboard
                </a>
            </li>


            {{-- ================= POS ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#posMenu" aria-expanded="true">
                    POS
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="posMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-cash-register me-2 text-primary"></i> Sales
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-receipt me-2 text-primary"></i> Invoices
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-undo me-2 text-primary"></i> Returns
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-file-alt me-2 text-primary"></i> Quotations
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-ticket-alt me-2 text-primary"></i> Coupons
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-tags me-2 text-primary"></i> Discounts
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-gift me-2 text-primary"></i> Gift Cards
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= INVENTORY ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#inventoryMenu" aria-expanded="true">
                    Inventory
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="inventoryMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-box me-2 text-primary"></i> Products
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-layer-group me-2 text-primary"></i> Categories
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-tags me-2 text-primary"></i> Brands
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-balance-scale me-2 text-primary"></i> Units
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-barcode me-2 text-primary"></i> Barcodes
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-warehouse me-2 text-primary"></i> Warehouses
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= PURCHASES ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#purchaseMenu" aria-expanded="true">
                    Purchases
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="purchaseMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-shopping-cart me-2 text-primary"></i> Purchases
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-file-invoice me-2 text-primary"></i> Orders
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-undo me-2 text-primary"></i> Returns
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-truck me-2 text-primary"></i> Suppliers
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-user-tie me-2 text-primary"></i> Billers
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= CONTACTS ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#contactsMenu" aria-expanded="true">
                    Contacts
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="contactsMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-users me-2 text-primary"></i> Customers
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-user-tie me-2 text-primary"></i> Suppliers
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= FINANCE ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#financeMenu" aria-expanded="true">
                    Finance
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="financeMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-wallet me-2 text-primary"></i> Expenses
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-coins me-2 text-primary"></i> Income
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-university me-2 text-primary"></i> Banks
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-exchange-alt me-2 text-primary"></i> Transfers
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= HRM ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#hrmMenu" aria-expanded="true">
                    HRM
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="hrmMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-user me-2 text-primary"></i> Employees
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-calendar-check me-2 text-primary"></i> Attendance
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-money-check me-2 text-primary"></i> Payroll
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= REPORTS ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#reportsMenu" aria-expanded="true">
                    Reports
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="reportsMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-chart-line me-2 text-primary"></i> Sales
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-boxes me-2 text-primary"></i> Inventory
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-file-invoice me-2 text-primary"></i> Purchases
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-file-alt me-2 text-primary"></i> Tax
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= SETTINGS ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#settingsMenu" aria-expanded="true">
                    Settings
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="settingsMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-cog me-2 text-primary"></i> General
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-tools me-2 text-primary"></i> System
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-dollar-sign me-2 text-primary"></i> Financial
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= USERS ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#usersMenu" aria-expanded="true">
                    Users
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="usersMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-users me-2 text-primary"></i> Users
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-user-shield me-2 text-primary"></i> Roles
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= SYSTEM PAGES ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#systemMenu" aria-expanded="true">
                    System Pages
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="systemMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-file-alt me-2 text-primary"></i> Pricing
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-exclamation-circle me-2 text-primary"></i> Error Pages
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-tools me-2 text-primary"></i> Maintenance
                            </a></li>
                    </ul>
                </div>
            </li>


            {{-- ================= HELP ================= --}}
            <li class="nav-item section-divider">
                <a class="nav-link fw-semibold text-dark d-flex justify-content-between" data-bs-toggle="collapse"
                    href="#helpMenu" aria-expanded="true">
                    Help
                    <i class="fas fa-angle-down small"></i>
                </a>

                <div class="collapse show" id="helpMenu">
                    <ul class="nav flex-column ms-3 mt-2">
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-book me-2 text-primary"></i> Documentation
                            </a></li>
                        <li><a href="#" class="nav-link text-muted">
                                <i class="fas fa-history me-2 text-primary"></i> Changelog
                            </a></li>
                    </ul>
                </div>
            </li>

        </ul>
    </div>
</aside>