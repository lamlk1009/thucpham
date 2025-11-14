<%@page import="model.loaisp"%>
<%@page import="java.util.List"%>
<%@page import="model.sanpham"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link href="css/chucnang.css" rel="stylesheet" type="text/css"/>
    <title>Sửa sản phẩm</title>
</head>
<body>
<%
    sanpham sp = (sanpham) request.getAttribute("sp");
    List<loaisp> dsLoai = (List<loaisp>) request.getAttribute("dsLoai");
%>

<div class="container">
    <h2>✏ SỬA THÔNG TIN SẢN PHẨM</h2>

    <% if (sp == null) { %>
        <h3 class="error">Không tìm thấy sản phẩm cần sửa!</h3>
        <a href="dssanpham" class="btn">Quay lại</a>
    <% } else { %>
        <form action="sua" method="post">
            <table class="styled-table">
                <tr><th>Mã SP</th><td><input type="text" name="masp" value="<%= sp.getMasp() %>" readonly></td></tr>
                <tr><th>Tên SP</th><td><input type="text" name="tensp" value="<%= sp.getTensp() %>" required></td></tr>
                <tr>
                    <th>Loại SP</th>
                    <td>
                        <select name="maloai" required>
                            <% 
                                for (loaisp l : dsLoai) {
                                    String selected = l.getMaloai().equals(sp.getMaloai()) ? "selected" : "";
                            %>
                            <option value="<%= l.getMaloai() %>" <%= selected %>><%= l.getTenloai() %></option>
                            <% } %>
                        </select>
                    </td>
                </tr>
                <tr><th>Giá</th><td><input type="number" name="gia" step="0.01" value="<%= sp.getGia() %>" required></td></tr>
                <tr><th>Ngày SX</th><td><input type="date" name="ngaysx" value="<%= sp.getNgaysx() %>" required></td></tr>
                <tr><th>Hạn SD</th><td><input type="date" name="hansd" value="<%= sp.getHansd() %>" required></td></tr>
                <tr><th>Mã NCC</th><td><input type="text" name="mancc" value="<%= sp.getMancc() %>" required></td></tr>
                <tr><th>Số lượng</th><td><input type="number" name="soluong" value="<%= sp.getSoluong() %>" required></td></tr>
                <tr>
                    <td colspan="2" class="actions">
                        <button type="submit" class="btn update-btn">Cập nhật</button>
                        <a href="dssanpham" class="btn back-btn">Quay lại</a>
                    </td>
                </tr>
            </table>
        </form>
    <% } %>
</div>
</body>
</html>
