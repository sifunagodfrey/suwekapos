<header>
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
        <div class="container">
            <a class="navbar-brand fw-bold" href="{{ route('home') }}">
                Suweka POS
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu"
                aria-controls="navMenu" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navMenu">
                <ul class="navbar-nav ms-auto">

                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('pricing') ? 'active fw-semibold' : '' }}"
                            href="{{ route('pricing') }}">
                            Pricing
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('features') ? 'active fw-semibold' : '' }}"
                            href="{{ route('features') }}">
                            Features
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('terms') ? 'active fw-semibold' : '' }}"
                            href="{{ route('terms') }}">
                            Terms
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('contact') ? 'active fw-semibold' : '' }}"
                            href="{{ route('contact') }}">
                            Contact
                        </a>
                    </li>

                </ul>
            </div>
        </div>
    </nav>
</header>