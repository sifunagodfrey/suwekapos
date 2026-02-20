@extends('layouts.frontend')

@section('content')

    {{-- -------------------
    // Hero Section
    // ------------------- --}}
    <section class="py-5 bg-light">
        <div class="container text-center">
            <h1 class="fw-bold display-5 mb-3">
                Terms & Conditions
            </h1>
            <p class="text-muted mb-0">
                Please read these terms carefully before using Suweka POS.
            </p>
        </div>
    </section>


    {{-- -------------------
    // Terms Content
    // ------------------- --}}
    <section class="py-5 bg-white">
        <div class="container" style="max-width: 900px;">

            <p class="text-muted small mb-4">
                Last updated: {{ date('F d, Y') }}
            </p>

            {{-- 1. Introduction --}}
            <h4 class="fw-bold mt-4">1. Introduction</h4>
            <p class="text-muted">
                These Terms & Conditions govern your use of Suweka POS and its services.
                By accessing or using the platform, you agree to comply with and be bound
                by these terms.
            </p>

            {{-- 2. Definitions --}}
            <h4 class="fw-bold mt-5">2. Definitions</h4>
            <p class="text-muted">
                "Platform" refers to Suweka POS.
                "User" refers to any individual or business using the platform.
                "Services" refer to the features, tools, and functionalities provided.
            </p>

            {{-- 3. Account Registration --}}
            <h4 class="fw-bold mt-5">3. Account Registration</h4>
            <p class="text-muted">
                Users must provide accurate information when registering.
                You are responsible for maintaining the confidentiality of your account
                credentials and for all activities under your account.
            </p>

            {{-- 4. Acceptable Use --}}
            <h4 class="fw-bold mt-5">4. Acceptable Use</h4>
            <ul class="text-muted">
                <li>Do not use the platform for unlawful activities.</li>
                <li>Do not attempt unauthorized access to the system.</li>
                <li>Do not misuse financial or reporting tools.</li>
                <li>Comply with all applicable local laws and regulations.</li>
            </ul>

            {{-- 5. Subscription & Payments --}}
            <h4 class="fw-bold mt-5">5. Subscription & Payments</h4>
            <p class="text-muted">
                Some features require paid subscriptions. All fees are billed
                according to the selected plan. Failure to pay may result in
                suspension or termination of services.
            </p>

            {{-- 6. Data & Privacy --}}
            <h4 class="fw-bold mt-5">6. Data & Privacy</h4>
            <p class="text-muted">
                We respect your privacy and protect your business data.
                Please review our Privacy Policy for more details on how we
                collect and use information.
            </p>

            {{-- 7. Limitation of Liability --}}
            <h4 class="fw-bold mt-5">7. Limitation of Liability</h4>
            <p class="text-muted">
                Suweka POS shall not be liable for any indirect, incidental,
                or consequential damages arising from the use or inability
                to use the platform.
            </p>

            {{-- 8. Termination --}}
            <h4 class="fw-bold mt-5">8. Termination</h4>
            <p class="text-muted">
                We reserve the right to suspend or terminate accounts
                that violate these terms without prior notice.
            </p>

            {{-- 9. Changes to Terms --}}
            <h4 class="fw-bold mt-5">9. Changes to Terms</h4>
            <p class="text-muted">
                We may update these Terms & Conditions periodically.
                Continued use of the platform after changes indicates
                acceptance of the revised terms.
            </p>

            {{-- 10. Contact Information --}}
            <h4 class="fw-bold mt-5">10. Contact Information</h4>
            <p class="text-muted">
                If you have any questions regarding these Terms,
                please contact us via the Contact page.
            </p>

        </div>
    </section>

@endsection