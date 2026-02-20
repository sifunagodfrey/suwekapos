@extends('layouts.frontend')

@section('content')

    {{-- -------------------
    // Contact Section
    // ------------------- --}}
    <section class="py-5 bg-light">
        <div class="container">

            <div class="row g-5 align-items-start">

                {{-- =========================
                LEFT COLUMN
                ========================== --}}
                <div class="col-lg-6">

                    <h1 class="fw-bold display-5 mb-5">
                        Contact Support
                    </h1>

                    {{-- Call Support --}}
                    <div class="card border-0 shadow-sm rounded-4 mb-4">
                        <div class="card-body p-4 d-flex align-items-start">
                            <div class="me-3 fs-4 text-primary">
                                <i class="fa-solid fa-phone"></i>
                            </div>
                            <div>
                                <h5 class="fw-semibold mb-2">
                                    Call Support (Mon–Fri 9–5:30)
                                </h5>
                                <a href="tel:+254700000000" class="text-primary fw-semibold text-decoration-none">
                                    +254 700 000 000 →
                                </a>
                            </div>
                        </div>
                    </div>

                    {{-- Support Ticket --}}
                    <div class="card border-0 shadow-sm rounded-4 mb-4">
                        <div class="card-body p-4 d-flex align-items-start">
                            <div class="me-3 fs-4 text-primary">
                                <i class="fa-solid fa-headset"></i>
                            </div>
                            <div>
                                <h5 class="fw-semibold mb-2">
                                    Log a Support Ticket
                                </h5>
                                <a href="#" class="text-primary fw-semibold text-decoration-none">
                                    support@suwekapos.com →
                                </a>
                            </div>
                        </div>
                    </div>

                    {{-- Email Support --}}
                    <div class="card border-0 shadow-sm rounded-4">
                        <div class="card-body p-4 d-flex align-items-start">
                            <div class="me-3 fs-4 text-primary">
                                <i class="fa-solid fa-envelope"></i>
                            </div>
                            <div>
                                <h5 class="fw-semibold mb-2">
                                    Email Support
                                </h5>
                                <a href="mailto:support@suwekapos.com"
                                    class="text-primary fw-semibold text-decoration-none">
                                    support@suwekapos.com →
                                </a>
                            </div>
                        </div>
                    </div>

                </div>


                {{-- =========================
                RIGHT COLUMN (FORM)
                ========================== --}}
                <div class="col-lg-6">

                    <div class="card border-0 shadow rounded-4">
                        <div class="card-body p-5">

                            <h4 class="fw-bold mb-3">
                                Experiencing an issue? We can help!
                            </h4>

                            <p class="text-muted mb-4">
                                Our friendly support team is on hand to help you resolve
                                any issues you may be experiencing with your system.
                            </p>

                            <form method="POST" action="#">
                                @csrf

                                {{-- Name Row --}}
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small">
                                            First name *
                                        </label>
                                        <input type="text" name="first_name" class="form-control rounded-3" required>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small">
                                            Last name *
                                        </label>
                                        <input type="text" name="last_name" class="form-control rounded-3" required>
                                    </div>
                                </div>

                                {{-- Company --}}
                                <div class="mb-3">
                                    <label class="form-label small">
                                        Company name *
                                    </label>
                                    <input type="text" name="company" class="form-control rounded-3" required>
                                </div>

                                {{-- Phone & Email --}}
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small">
                                            Phone number
                                        </label>
                                        <input type="text" name="phone" class="form-control rounded-3">
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small">
                                            Email *
                                        </label>
                                        <input type="email" name="email" class="form-control rounded-3" required>
                                    </div>
                                </div>

                                {{-- Message --}}
                                <div class="mb-4">
                                    <label class="form-label small">
                                        Message
                                    </label>
                                    <textarea name="message" rows="4" class="form-control rounded-3"></textarea>
                                </div>

                                {{-- Submit --}}
                                <button type="submit" class="btn btn-primary px-4 py-2 rounded-3">
                                    Submit →
                                </button>

                            </form>

                        </div>
                    </div>

                </div>

            </div>

        </div>
    </section>

@endsection