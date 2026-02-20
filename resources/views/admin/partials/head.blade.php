<head>
    {{-- -------------------
    | Meta Tags
    -------------------- --}}
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>
        @yield('title', config('app.name', 'Suweka POS') . ' - Admin')
    </title>

    {{-- -------------------
    | Vite Compiled Assets
    | (Bootstrap + Font Awesome + Custom CSS + App JS)
    -------------------- --}}
    @vite(['resources/css/app.css', 'resources/js/app.js'])

    @stack('styles')
</head>