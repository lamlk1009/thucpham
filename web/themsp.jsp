<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>➕ Thêm sản phẩm mới</title>
    <link href="css/themsp.css" rel="stylesheet" type="text/css"/>
</head>
<body>

<div class="container">
    <h2>➕ Thêm sản phẩm mới</h2>

    <!-- Hiển thị thông báo lỗi -->
    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form action="them" method="post">
        <table class="form-table">
            <tr>
                <td><label for="masp">Mã sản phẩm:</label></td>
                <td><input type="text" id="masp" name="masp" placeholder="Nhập mã sản phẩm" required></td>
            </tr>

            <tr>
                <td><label for="tensp">Tên sản phẩm:</label></td>
                <td><input type="text" id="tensp" name="tensp" placeholder="Nhập tên sản phẩm" required></td>
            </tr>

            <tr>
                <td><label for="maloai">Loại sản phẩm:</label></td>
                <td>
                    <select id="maloai" name="maloai" required>
                        <option value="">-- Chọn loại sản phẩm --</option>
                        <c:forEach var="loai" items="${dsLoai}">
                            <option value="${loai.maloai}">${loai.tenloai}</option>
                        </c:forEach>
                    </select>
                </td>
            </tr>

            <tr>
                <td><label for="gia">Giá (VNĐ):</label></td>
                <td><input type="number" id="gia" name="gia" step="0.01" min="0" placeholder="Nhập giá bán" required></td>
            </tr>

            <tr>
                <td><label for="ngaysx">Ngày sản xuất:</label></td>
                <td><input type="date" id="ngaysx" name="ngaysx" required></td>
            </tr>

            <tr>
                <td><label for="hansd">Hạn sử dụng:</label></td>
                <td><input type="date" id="hansd" name="hansd" required></td>
            </tr>

            <tr>
                <td><label for="mancc">Mã nhà cung cấp:</label></td>
                <td><input type="text" id="mancc" name="mancc" placeholder="Nhập mã NCC" required></td>
            </tr>

            <tr>
                <td><label for="soluong">Số lượng:</label></td>
                <td><input type="number" id="soluong" name="soluong" min="1" placeholder="Nhập số lượng" required></td>
            </tr>
        </table>

        <div class="btn-container">
            <button type="submit" class="btn">💾 Thêm sản phẩm</button>
            <a href="dssanpham" class="btn back">⬅ Quay lại</a>
        </div>
    </form>
</div>

</body>
</html>
