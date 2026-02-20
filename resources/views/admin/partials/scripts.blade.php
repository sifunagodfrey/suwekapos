{{-- -------------------
| Global Admin Scripts
-------------------- --}}
<script>
    // -------------------
    // Hide Loader After Page Load
    // -------------------
    window.addEventListener('load', function () {
        const loader = document.getElementById('globalLoader');
        if (loader) {
            loader.style.transition = "opacity 0.3s ease";
            loader.style.opacity = "0";
            setTimeout(() => loader.remove(), 300);
        }
    });

    // -------------------
    // Sidebar Toggle
    // -------------------
    document.addEventListener('DOMContentLoaded', function () {
        const toggleBtn = document.getElementById('sidebarToggle');
        const sidebar = document.getElementById('adminSidebar');

        toggleBtn?.addEventListener('click', function () {
            sidebar.classList.toggle('d-none');
        });
    });
</script>

@stack('scripts')