<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đặt hàng thành công</title>
<style>
    body {
        font-family: "Segoe UI", sans-serif;
        background: #ecf9f2;
        text-align: center;
        padding-top: 100px;
    }
    .success {
        background: white;
        display: inline-block;
        padding: 40px 60px;
        border-radius: 15px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }
    h2 {
        color: #2ecc71;
    }
    a {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        background: #2ecc71;
        color: white;
        padding: 10px 25px;
        border-radius: 8px;
    }
</style>
</head>
<body>

<div class="success">
    <h2>🎉 Đặt hàng thành công!</h2>
    <%
        String phuongthuc = (String) session.getAttribute("phuongthuc");
        if ("bank".equals(phuongthuc)) {
    %>
        <p>Bạn đã chọn <b>Thanh toán qua ngân hàng</b>.</p>
        <p>Chúng tôi sẽ gửi thông tin chuyển khoản qua email hoặc SMS.</p>
    <% } else { %>
        <p>Bạn đã chọn <b>Thanh toán khi nhận hàng (COD)</b>.</p>
        <p>Vui lòng chuẩn bị tiền mặt khi nhận sản phẩm.</p>
    <% } %>
    <a href="giaodien.jsp">🛍 Tiếp tục mua hàng</a>
</div>

</body>
</html>
