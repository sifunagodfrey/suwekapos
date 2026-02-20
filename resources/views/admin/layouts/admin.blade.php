<!DOCTYPE html>
<html lang="en">

{{-- -------------------
| Head
-------------------- --}}
@include('admin.partials.head')

<body class="admin-body">

    {{-- -------------------
    | Global Loader Overlay
    -------------------- --}}
    @include('admin.partials.loader')

    <div class="admin-wrapper">

        {{-- -------------------
        | Sidebar (Fixed)
        -------------------- --}}
        @include('admin.partials.sidebar')

        {{-- -------------------
        | Main Content Wrapper
        -------------------- --}}
        <div class="admin-main d-flex flex-column">

            {{-- -------------------
            | Top Navigation Bar
            -------------------- --}}
            @include('admin.partials.topbar')

            {{-- -------------------
            | Scrollable Page Content
            -------------------- --}}
            <main class="admin-content grow overflow-auto py-4 px-4">

                {{-- Page Header --}}
                @hasSection('page-header')
                    <div class="mb-4">
                        @yield('page-header')
                    </div>
                @endif

                {{-- Flash Alerts --}}
                @include('admin.partials.alerts')

                {{-- Main Dynamic Content --}}
                @yield('content')

            </main>

            {{-- -------------------
            | Footer
            -------------------- --}}
            @include('admin.partials.footer')

        </div>

    </div>

    {{-- -------------------
    | Scripts
    -------------------- --}}
    @include('admin.partials.scripts')

</body>

</html>