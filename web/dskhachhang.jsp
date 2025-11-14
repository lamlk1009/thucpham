<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.khachhang" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách khách hàng</title>
    <link href="css/ds.css" rel="stylesheet" type="text/css"/>
</head>
<center>
<body>

    <h2>📋 DANH SÁCH KHÁCH HÀNG</h2>

    <table>
        <tr>
            <th>Mã KH</th>
            <th>Tên KH</th>
            <th>Số điện thoại</th>
            <th>Địa chỉ</th>
            <th>Mật khẩu</th>
        </tr>
        <%
            List<khachhang> ds = (List<khachhang>) request.getAttribute("dsKhachHang");
            if (ds != null && !ds.isEmpty()) {
                for (khachhang kh : ds) {
        %>
        <tr>
            <td><%= kh.getMakh() %></td>
            <td><%= kh.getTenkh() %></td>
            <td><%= kh.getSdt() %></td>
            <td><%= kh.getDiachi() %></td>
            <td><%= kh.getPass() %></td>
        </tr>
        <% 
                }
            } else { 
        %>
        <tr>
            <td colspan="5">Không có khách hàng nào trong cơ sở dữ liệu</td>
        </tr>
        <% } %>
    </table>

    <!-- Nút quay lại -->
    <div class="back-button">
        <a href="giaodien.jsp">← Quay lại Trang chủ</a>
    </div>

</body>
</center>
</html>
