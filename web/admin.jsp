<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.sanpham, model.khachhang" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>FoodHub - Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <!-- CSS -->
    <link href="css/css_admin.css" rel="stylesheet" type="text/css"/>
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
    <div class="dashboard-container">
        <!-- SIDEBAR -->
        <aside class="sidebar">
            <div class="logo">
                <div class="logo-icon"><i class="fas fa-store"></i></div>
                <div class="logo-text">FoodStore</div>
                <div class="logo-subtext">Quản lý bán hàng</div>
            </div>

            <nav class="menu">
                <div class="menu-header">Menu chính</div>
                <a href="dssanpham" class="menu-item active" data-page="sp">
                    <i class="fas fa-box-open"></i>
                    <span class="menu-text">Sản phẩm</span>
                </a>
                <a href="dskh" class="menu-item" data-page="kh">
                    <i class="fas fa-users"></i>
                    <span class="menu-text">Khách hàng</span>
                </a>
                <a href="dsloai" class="menu-item" data-page="loai">
                    <i class="fas fa-tags"></i>
                    <span class="menu-text">Loại SP</span>
                </a>

                <div class="menu-header" style="margin-top:12px;">Khác</div>
                <a href="#" class="menu-item" data-page="thongke">
                    <i class="fas fa-chart-bar"></i>
                    <span class="menu-text">Thống kê</span>
                </a>
                <a href="#" class="menu-item" data-page="cai-dat">
                    <i class="fas fa-cog"></i>
                    <span class="menu-text">Cài đặt</span>
                </a>
            </nav>

            <div class="menu-bottom">
                <a href="giaodien.jsp" class="menu-item">
                    <i class="fas fa-arrow-left"></i>
                    <span class="menu-text">Trang khách hàng</span>
                </a>
                <a href="#" class="menu-item logout" id="logoutBtn">
                    <i class="fas fa-sign-out-alt"></i>
                    <span class="menu-text">Đăng xuất</span>
                </a>
            </div>
        </aside>

        <!-- MAIN -->
        <main class="main-content">
            <header class="header">
                <div>
                    <h1 class="header-title">Tổng quan</h1>
                    <p class="header-subtitle">Chào mừng đến với hệ thống quản lý bán hàng thực phẩm</p>
                </div>
                <div class="header-actions">
                    <div class="search-box">
                        <input id="globalSearch" type="text" placeholder="Tìm kiếm...">
                        <i class="fas fa-search"></i>
                    </div>
                </div>
            </header>

            <!-- Overview Cards -->
            <section class="overview-cards">
                <div class="card square-card">
                    <div class="card-details">
                        <div class="top-row">
                            <div class="card-icon icon-green"><i class="fas fa-dollar-sign"></i></div>
                            <span class="card-percentage positive">+0.0%</span>
                        </div>
                        <div class="card-label">Doanh thu hôm nay</div>
                        <div class="card-value zero" data-value="0">0 đ</div>
                    </div>
                </div>

                <div class="card square-card">
                    <div class="card-details">
                        <div class="top-row">
                            <div class="card-icon cart-icon"><i class="fas fa-shopping-cart"></i></div>
                            <span class="card-percentage positive">+0.0%</span>
                        </div>
                        <div class="card-label">Đơn hàng</div>
                        <div class="card-value zero" data-value="0">0</div>
                    </div>
                </div>

                <div class="card square-card">
                    <div class="card-details">
                        <div class="top-row">
                            <div class="card-icon users-icon"><i class="fas fa-user-friends"></i></div>
                            <span class="card-percentage positive">+0.0%</span>
                        </div>
                        <div class="card-label">Khách hàng</div>
                        <div class="card-value zero" data-value="0">0</div>
                    </div>
                </div>

                <div class="card square-card">
                    <div class="card-details">
                        <div class="top-row">
                            <div class="card-icon product-icon"><i class="fas fa-box"></i></div>
                            <span class="card-percentage positive">+0.0%</span>
                        </div>
                        <div class="card-label">Sản phẩm</div>
                        <div class="card-value zero" data-value="0">0</div>
                    </div>
                </div>
            </section>

            <!-- Bottom Sections -->
            <section class="bottom-sections">
                <div class="section-panel recent-orders-section">
                    <h2>Đơn hàng gần đây</h2>
                    <div class="empty-state">
                        <i class="fas fa-clipboard-list"></i>
                        <p>Chưa có đơn hàng nào.</p>
                    </div>
                </div>

                <div class="section-panel out-of-stock-section">
                    <h2>Sản phẩm sắp hết</h2>
                    <div class="empty-state">
                        <i class="fas fa-box-open"></i>
                        <p>Không có sản phẩm nào sắp hết.</p>
                    </div>
                </div>
            </section>

            <!-- Table sample (dssanpham preview) -->
            <section class="content-panel">
                <div class="content-card">
                    <h3><i class="fas fa-list"></i> Danh sách gần đây</h3>

                    <div class="table-wrap">
                        <table>
                            <thead>
                                <tr>
                                    <th>Mã</th>
                                    <th>Tên</th>
                                    <th>Trạng thái</th>
                                    <th>Ngày tạo</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>#001</td>
                                    <td>Sản phẩm mẫu</td>
                                    <td><span class="badge badge-active">Hoạt động</span></td>
                                    <td>22/10/2025</td>
                                    <td>
                                        <button class="btn btn-primary"><i class="fas fa-edit"></i> Sửa</button>
                                        <button class="btn btn-danger"><i class="fas fa-trash"></i> Xóa</button>
                                    </td>
                                </tr>
                                <!-- TODO: Render rows from DB using JSTL / scriptlets as needed -->
                            </tbody>
                        </table>
                    </div>
                </div>
            </section>
        </main>
    </div>

    <!-- JS -->
    <script src="js/js_admin.js" type="text/javascript"></script>
</body>
</html>
