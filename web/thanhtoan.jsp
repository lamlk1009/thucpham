<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thanh toán</title>
    <style>
        body {text-align:center; font-family:sans-serif; margin-top:50px;}
        .success {color:green; font-size:24px; margin-top:30px;}
    </style>
</head>
<body>

<h2>✅ Thanh toán thành công!</h2>

<%
    String ht = request.getParameter("thanhtoan");
    if (ht != null) {
        if (ht.equals("zalopay")) {
            out.println("<p class='success'>Bạn đã thanh toán qua ZaloPay!</p>");
        } else if (ht.equals("nhanhang")) {
            out.println("<p class='success'>Bạn đã chọn hình thức nhận hàng rồi thanh toán!</p>");
        } else {
            out.println("<p class='success'>Bạn đã thanh toán bằng chuyển khoản ngân hàng!</p>");
        }
    }
%>

<a href="giaodien.jsp">← Quay lại trang chủ</a>

</body>
</html>
