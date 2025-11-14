// Simple UI behavior: active menu, responsive support, basic search (client-side filter demo)
document.addEventListener('DOMContentLoaded', function () {
    const menuItems = document.querySelectorAll('.menu-item');
    menuItems.forEach(item => {
        item.addEventListener('click', function (e) {
            // If this is a link to another page, let it navigate. If you use SPA, you can preventDefault.
            menuItems.forEach(i => i.classList.remove('active'));
            this.classList.add('active');
        });
    });

    // Demo: search input filters table rows by product name (client-only)
    const searchInput = document.getElementById('globalSearch');
    if (searchInput) {
        searchInput.addEventListener('input', function () {
            const q = this.value.trim().toLowerCase();
            const rows = document.querySelectorAll('table tbody tr');
            rows.forEach(r => {
                const cells = r.querySelectorAll('td');
                const txt = Array.from(cells).map(c => c.textContent.toLowerCase()).join(' ');
                r.style.display = q === '' || txt.includes(q) ? '' : 'none';
            });
        });
    }

    // Optional: logout button behavior (demo)
    const logoutBtn = document.getElementById('logoutBtn');
    if (logoutBtn) {
        logoutBtn.addEventListener('click', function (e) {
            // Replace with real logout action or confirmation
            if (!confirm('Bạn có chắc muốn đăng xuất?')) e.preventDefault();
        });
    }
});
