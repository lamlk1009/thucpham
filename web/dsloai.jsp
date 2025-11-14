<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh sách loại sản phẩm</title>
    <link href="css/ds.css" rel="stylesheet" type="text/css"/>
</head>
<body>

<div class="container">
    <h2>📋 DANH SÁCH LOẠI SẢN PHẨM</h2>

    <div class="actions">
        <a href="themloai" class="btn add">➕ Thêm loại mới</a>
    </div>

    <table class="data-table">
        
        <thead>
            <tr>
                <th>Mã loại</th>
                <th>Tên loại</th>
                
                <th>Hành động</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="loai" items="${dsLoai}">
                <tr>
                    <td>${loai.maloai}</td>
                    <td>${loai.tenloai}</td>
                    
                    <td>
                        <a href="sualoai?maloai=${loai.maloai}" class="btn small edit">✏️ Sửa</a>
                        <a href="xoaloai?maloai=${loai.maloai}" class="btn small delete">🗑️ Xóa</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty dsLoai}">
                <tr><td colspan="4" class="empty">Không có loại sản phẩm nào.</td></tr>
            </c:if>
        </tbody>
    </table>

    <a href="giaodien.jsp" class="btn back">⬅ Quay lại trang chính</a>
</div>

</body>
</html>
