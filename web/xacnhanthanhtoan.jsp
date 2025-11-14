<%@ page import="java.util.*, model.sanpham" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="css/thanhtoan.css" rel="stylesheet" type="text/css"/>
<title>Xác nh?n thanh toán</title>
</head>
<body>

<h2 style="text-align:center; color:#2ecc71;">Xác nh?n thanh toán</h2>

<%
List<sanpham> ds = (List<sanpham>) session.getAttribute("sanphamThanhToan");
double tongTien = 0;
if (ds != null && !ds.isEmpty()) {
%>

<table border="1" cellspacing="0" cellpadding="8" style="width:80%; margin:auto; border-collapse:collapse;">
<tr style="background:#2ecc71; color:white;">
<th>Tên s?n ph?m</th><th>Giá</th><th>S? l??ng</th><th>Thành ti?n</th>
</tr>

<%
for (sanpham sp : ds) {
    double thanhTien = sp.getGia() * sp.getSoluong();
    tongTien += thanhTien;
%>
<tr>
<td><%= sp.getTensp() %></td>
<td><%= String.format("%,.0f", sp.getGia()) %>?</td>
<td><%= sp.getSoluong() %></td>
<td><%= String.format("%,.0f", thanhTien) %>?</td>
</tr>
<% } %>

</table>

<h3 style="text-align:center;">T?ng ti?n: <span style="color:red;"><%= String.format("%,.0f", tongTien) %>?</span></h3>

<% } else { %>
<h3 style="text-align:center; color:red;">Không có s?n ph?m ???c ch?n!</h3>
<% } %>

</body>
</html>
