<!DOCTYPE html>
<html lang="en">

@include('frontend.partials.head')

<body class="bg-light d-flex flex-column min-vh-100">

    @include('frontend.partials.navbar')

    <main class="flex-fill">
        @yield('content')
    </main>

    @include('frontend.partials.footer')

    @include('frontend.partials.scripts')

</body>

</html>