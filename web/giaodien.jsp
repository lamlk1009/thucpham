<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.sanpham" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FreshFood - Thực phẩm tươi sống</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Inter, system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
        }

        :root {
            --primary: #1f8e59;
            --muted: #6b7280;
            --card: #fff;
            --bg: #f7faf9;
        }

        body {
            background: var(--bg);
            color: #111;
        }

        .container {
            max-width: 1100px;
            margin: 24px auto;
            padding: 0 16px;
        }

        @keyframes pulse-red {
            0%, 100% {
                background: #fee2e2;
                color: #991b1b;
            }
            50% {
                background: #fca5a5;
                color: #7f1d1d;
            }
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }

        @keyframes slideUp {
            from {
                transform: translateY(30px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        /* Topbar */
        .topbar {
            background: linear-gradient(90deg, var(--primary), #16a34a);
            color: #fff;
            font-size: 14px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 6px 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .topbar .left {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .topbar .right {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .topbar a {
            color: #fff;
            text-decoration: none;
            font-weight: 500;
            transition: opacity 0.3s;
        }

        .topbar a:hover {
            opacity: 0.8;
        }

        /* Header */
        header {
            background: #fff;
            border-radius: 12px;
            padding: 14px 18px;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 6px 18px rgba(12, 23, 36, 0.06);
            margin-top: 10px;
            transition: box-shadow 0.3s;
        }

        header:hover {
            box-shadow: 0 8px 24px rgba(12, 23, 36, 0.1);
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            color: #111;
        }

        .logo .mark {
            width: 48px;
            height: 48px;
            border-radius: 10px;
            background: linear-gradient(135deg, #f97316, #ef4444);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-weight: 700;
            transition: transform 0.3s;
        }

        .logo .mark:hover {
            transform: scale(1.05);
        }

        .logo h1 {
            font-size: 20px;
        }

        .search {
            flex: 1;
            display: flex;
            align-items: center;
            gap: 8px;
            position: relative;
        }

        .search input {
            flex: 1;
            padding: 10px 12px;
            border: 1px solid #e6e6e6;
            border-radius: 10px;
            transition: all 0.3s;
        }

        .search input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(31, 142, 89, 0.1);
        }

        /* Suggestions */
        .suggestions-list {
            position: absolute;
            top: 100%;
            left: 0;
            right: 0;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
            max-height: 300px;
            overflow-y: auto;
            z-index: 100;
            margin-top: 8px;
            list-style: none;
        }

        .suggestions-list li {
            padding: 12px;
            cursor: pointer;
            transition: background 0.2s;
            border-bottom: 1px solid #f3f4f6;
        }

        .suggestions-list li:last-child {
            border-bottom: none;
        }

        .suggestions-list li:hover {
            background: #f9fafb;
        }

        .icon-group {
            display: flex;
            gap: 12px;
            align-items: center;
        }

        .icon-group i,
        .icon-group a {
            width: 44px;
            height: 44px;
            border-radius: 10px;
            background: #eef2ff;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 18px;
            color: var(--primary);
            text-decoration: none;
        }

        .icon-group i:hover,
        .icon-group a:hover {
            background: #dbeafe;
            transform: scale(1.05);
        }

        /* Categories */
        nav.categories {
            margin-top: 16px;
            background: #fff;
            padding: 12px;
            border-radius: 12px;
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
        }

        .cat {
            padding: 8px 12px;
            border-radius: 999px;
            background: transparent;
            color: var(--muted);
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 500;
            text-decoration: none;
            display: inline-block;
        }

        .cat:hover {
            background: #f3f4f6;
            transform: translateY(-2px);
        }

        .cat.active {
            background: var(--primary);
            color: #fff;
            box-shadow: 0 2px 8px rgba(31, 142, 89, 0.3);
        }

        /* Hero */
        .hero {
            margin-top: 18px;
            background: linear-gradient(90deg, #fff 60%, #f0fff4 40%);
            padding: 22px;
            border-radius: 12px;
            display: flex;
            gap: 18px;
            align-items: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }

        .hero .left {
            flex: 1;
        }

        .hero h2 {
            font-size: 24px;
            margin-bottom: 8px;
        }

        .hero p {
            color: var(--muted);
            margin-bottom: 12px;
        }

        .hero .art {
            width: 220px;
            height: 140px;
            background: url('anh/Screenshot 2025-10-22 143948.png') center/cover;
            border-radius: 10px;
            transition: transform 0.3s;
        }

        .hero .art:hover {
            transform: scale(1.03);
        }

        /* Products Grid */
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 14px;
            margin-top: 18px;
        }

        .card {
            background: var(--card);
            padding: 12px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(12, 23, 36, 0.04);
            display: flex;
            flex-direction: column;
            transition: all 0.3s;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 32px rgba(12, 23, 36, 0.12);
        }

        .thumb {
            height: 140px;
            border-radius: 8px;
            background-size: cover;
            background-position: center;
            margin-bottom: 10px;
            transition: transform 0.3s;
            overflow: hidden;
        }

        .card:hover .thumb {
            transform: scale(1.05);
        }

        .title {
            font-weight: 600;
            margin-bottom: 6px;
        }

        .price {
            font-weight: 700;
            color: var(--primary);
            font-size: 16px;
        }

        .btn-group {
            display: flex;
            gap: 6px;
            margin-top: 12px;
        }

        .btn-group button,
        .btn-group a {
            flex: 1;
            background: var(--primary);
            color: #fff;
            border: none;
            padding: 8px 12px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 600;
            text-decoration: none;
            text-align: center;
            font-size: 14px;
        }

        .btn-group button:hover,
        .btn-group a:hover {
            background: #16a34a;
            transform: scale(1.05);
        }

        .btn-group .btn-detail {
            background: #6b7280;
        }

        .btn-group .btn-detail:hover {
            background: #4b5563;
        }

        /* Modal Admin */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.6);
            display: none;
            align-items: center;
            justify-content: center;
            z-index: 1000;
            animation: fadeIn 0.3s;
        }

        .modal-overlay.show {
            display: flex;
        }

        .auth-modal {
            background: #fff;
            border-radius: 16px;
            max-width: 500px;
            width: 90%;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: slideUp 0.3s;
            padding: 32px;
            position: relative;
        }

        .modal-close {
            position: absolute;
            top: 12px;
            right: 12px;
            width: 36px;
            height: 36px;
            background: rgba(255, 255, 255, 0.9);
            border: none;
            border-radius: 50%;
            cursor: pointer;
            font-size: 20px;
            transition: all 0.3s;
        }

        .modal-close:hover {
            background: #f3f4f6;
            transform: scale(1.1);
        }

        .auth-modal h2 {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 24px;
            text-align: center;
            color: var(--primary);
        }

        .auth-form {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-input {
            padding: 12px;
            border: 2px solid #e5e7eb;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s;
        }

        .form-input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(31, 142, 89, 0.1);
        }

        .auth-btn {
            background: linear-gradient(135deg, var(--primary), #16a34a);
            color: #fff;
            border: none;
            padding: 14px;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
        }

        .auth-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(31, 142, 89, 0.3);
        }

        .error {
            color: #dc2626;
            text-align: center;
            font-size: 14px;
            margin-top: 8px;
        }

        /* Empty State */
        .empty-state {
            grid-column: 1 / -1;
            text-align: center;
            padding: 60px 20px;
        }

        .empty-state img {
            max-width: 400px;
            width: 100%;
            opacity: 0.6;
        }

        footer {
            margin: 20px 0;
            text-align: center;
            color: var(--muted);
            font-size: 14px;
        }

        @media (max-width: 640px) {
            .hero {
                flex-direction: column;
            }

            .hero .art {
                width: 100%;
                height: 160px;
            }
        }
    </style>
</head>
<body>

<!-- Thông báo sau khi login / đăng ký -->
<%
    String msg = (String) session.getAttribute("loginMessage");
    if (msg != null) {
%>
    <script>
        alert("<%= msg %>");
    </script>
<%
        session.removeAttribute("loginMessage");
    }
%>

<!-- TOPBAR -->
<div class="topbar">
    <div class="left">
        <span>Chào mừng đến với FreshFood - Thực phẩm tươi sống chất lượng</span>
        <span>📞 0888 301 518</span>
    </div>
    <div class="right">
        <span style="font-size:20px">🇻🇳</span>
        <% 
            String user = (String) session.getAttribute("user");
            if (user != null) { 
        %>
            <span>Xin chào, <%= user %></span>
            <a href="logout">Đăng xuất</a>
        <% } else { %>
            <a href="dangnhap.jsp">Đăng Nhập</a>
        <% } %>
    </div>
</div>

<div class="container">
    <!-- HEADER -->
    <header>
        <a href="hienthisp?loai=tatca" class="logo">
            <div class="mark">
                <i class="fas fa-leaf"></i>
            </div>
            <div>
                <h1>FreshFood</h1>
                <div style="font-size:12px;color:var(--muted)">Thực phẩm tươi sống</div>
            </div>
        </a>

        <div class="search">
            <input type="text" id="searchInput" placeholder="Tìm hàng, món, nhà cung cấp..." onkeyup="goiYTimKiem(this.value)">
            <ul id="suggestions" class="suggestions-list"></ul>
        </div>

        <div class="icon-group">
            <a href="giohang.jsp" title="Giỏ hàng">
                <i class="fa fa-shopping-cart"></i>
            </a>
            <i class="fa fa-user-shield" onclick="hienFormAdmin()" title="Đăng nhập Admin"></i>
        </div>
    </header>

    <!-- CATEGORIES -->
    <nav class="categories">
        <a href="hienthisp?loai=tatca" class="cat <%= request.getParameter("loai") == null || "tatca".equals(request.getParameter("loai")) ? "active" : "" %>">
            <i class="fas fa-home"></i> Tất cả
        </a>
        <a href="hienthisp?loai=ml1" class="cat <%= "ml1".equals(request.getParameter("loai")) ? "active" : "" %>">
            <i class="fas fa-carrot"></i> Rau củ
        </a>
        <a href="hienthisp?loai=ml4" class="cat <%= "ml4".equals(request.getParameter("loai")) ? "active" : "" %>">
            <i class="fas fa-apple-alt"></i> Trái cây
        </a>
        <a href="hienthisp?loai=ml2" class="cat <%= "ml2".equals(request.getParameter("loai")) ? "active" : "" %>">
            <i class="fas fa-fish"></i> Thực phẩm tươi sống
        </a>
        <a href="hienthisp?loai=ml3" class="cat <%= "ml3".equals(request.getParameter("loai")) ? "active" : "" %>">
            <i class="fas fa-bread-slice"></i> Gạo, Sữa & Trứng
        </a>
    </nav>

    <!-- HERO -->
    <section class="hero">
        <div class="left">
            <h2>Thực phẩm tươi sống - Giao tận nơi</h2>
            <p>Chất lượng tốt nhất, giá cả hợp lý. Đặt hàng ngay để nhận ưu đãi!</p>
        </div>
        <div class="art"></div>
    </section>

    <!-- PRODUCTS GRID -->
    <div class="grid">
        <%
            List<sanpham> list = (List<sanpham>) request.getAttribute("listSP");
            
            if (list != null && !list.isEmpty()) {
                for (sanpham sp : list) {
        %>
            <div class="card">
                <div class="thumb" style="background-image:url('anh/<%= sp.getAnh() %>')"></div>
                <div class="title"><%= sp.getTensp() %></div>
                <div class="price"><%= String.format("%,d", sp.getGia()) %>₫</div>
                
                <div class="btn-group">
                    <% if (user != null) { %>
                        <form action="muahang" method="post" style="flex:1">
                            <input type="hidden" name="masp" value="<%= sp.getMasp() %>">
                            <button type="submit" style="width:100%">
                                <i class="fas fa-shopping-bag"></i> Mua
                            </button>
                        </form>
                    <% } else { %>
                        <button onclick="yeuCauDangNhap()">
                            <i class="fas fa-shopping-bag"></i> Mua
                        </button>
                    <% } %>
                    <a href="<%= request.getContextPath() %>/chitietsp?id=<%= sp.getMasp() %>" class="btn-detail">
                        <i class="fas fa-info-circle"></i> Chi tiết
                    </a>
                </div>
            </div>
        <%
                }
            } else {
        %>
            <div class="empty-state">
                <img src="anh/Screenshot 2025-10-22 143948.png" alt="Không có sản phẩm" />
                <p style="margin-top:16px;color:var(--muted)">Không tìm thấy sản phẩm nào</p>
            </div>
        <%
            }
        %>
    </div>

    <footer>© 2025 FreshFood - Thực phẩm tươi sống</footer>
</div>

<!-- MODAL ADMIN -->
<div id="adminLoginForm" class="modal-overlay">
    <div class="auth-modal">
        <button class="modal-close" onclick="closeFormAdmin()">×</button>
        <h2><i class="fas fa-shield-alt"></i> Đăng nhập Admin</h2>
        <div class="auth-form">
            <div class="form-group">
                <input type="text" id="adminUser" class="form-input" placeholder="Tên đăng nhập">
            </div>
            <div class="form-group">
                <input type="password" id="adminPass" class="form-input" placeholder="Mật khẩu">
            </div>
            <button class="auth-btn" onclick="dangNhapAdmin()">
                <i class="fas fa-sign-in-alt"></i> Đăng nhập
            </button>
            <p class="error" id="adminError"></p>
        </div>
    </div>
</div>

<!-- SCRIPT -->
<script>
function goiYTimKiem(keyword) {
    const suggestionsBox = document.getElementById("suggestions");
    if (!suggestionsBox) return;

    if (keyword.trim() === "") {
        suggestionsBox.innerHTML = "";
        return;
    }

    fetch("<%= request.getContextPath() %>/timkiemgoiy?tensp=" + encodeURIComponent(keyword))
        .then(response => response.text())
        .then(html => {
            suggestionsBox.innerHTML = html;
        })
        .catch(error => console.error("Lỗi AJAX:", error));
}

function chonGoiY(masp) {
    window.location.href = "<%= request.getContextPath() %>/chitietsp?id=" + masp;
}

function yeuCauDangNhap() {
    if (confirm("Bạn cần đăng nhập để mua hàng. Đăng nhập ngay?")) {
        window.location.href = "dangnhap.jsp";
    }
}

function hienFormAdmin() {
    document.getElementById('adminLoginForm').classList.add('show');
    document.body.style.overflow = 'hidden';
}

function closeFormAdmin() {
    document.getElementById('adminLoginForm').classList.remove('show');
    document.body.style.overflow = 'auto';
    document.getElementById('adminError').innerText = '';
    document.getElementById('adminUser').value = '';
    document.getElementById('adminPass').value = '';
}

function dangNhapAdmin() {
    const user = document.getElementById('adminUser').value.trim();
    const pass = document.getElementById('adminPass').value.trim();

    if (!user || !pass) {
        document.getElementById('adminError').innerText = 'Vui lòng nhập đầy đủ thông tin!';
        return;
    }

    if (user === 'admin' && pass === '123456') {
        window.location.href = 'admin.jsp';
    } else {
        document.getElementById('adminError').innerText = 'Sai tên đăng nhập hoặc mật khẩu!';
    }
}

// Đóng popup khi click bên ngoài
document.getElementById('adminLoginForm').addEventListener('click', function(e) {
    if (e.target === this) {
        closeFormAdmin();
    }
});

// Enter để đăng nhập admin
document.getElementById('adminPass').addEventListener('keypress', function(e) {
    if (e.key === 'Enter') {
        dangNhapAdmin();
    }
});

// Đóng suggestions khi click ra ngoài
document.addEventListener('click', function(e) {
    const searchBox = document.querySelector('.search');
    if (!searchBox.contains(e.target)) {
        document.getElementById('suggestions').innerHTML = '';
    }
});
</script>

</body>
</html>