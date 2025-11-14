<%@page contentType="text/html;charset=UTF-8"%>
<%@page import="java.util.*"%>

<%
    Map<String, Object> hd = (Map<String, Object>) request.getAttribute("thongTinHD");
    List<Map<String, Object>> list = (List<Map<String, Object>>) request.getAttribute("chiTietList");
%>

<h2 style="text-align:center;">📦 Chi tiết đơn hàng #<%= hd.get("mahd") %></h2>

<div style="width:80%; margin:auto; margin-top:20px;">
    <p><b>Ngày đặt:</b> <%= hd.get("ngaylap") %></p>
    <p><b>Tổng tiền:</b> <%= String.format("%,d", hd.get("tongtien")) %> đ</p>
</div>

<table border="1" width="80%" align="center" style="border-collapse:collapse; margin-top:15px;">
    <tr style="background-color:#28a745; color:white;">
        <th>Ảnh</th>
        <th>Tên sản phẩm</th>
        <th>Số lượng</th>
        <th>Đơn giá</th>
        <th>Thành tiền</th>
    </tr>

    <%
        if (list != null && !list.isEmpty()) {
            for (Map<String, Object> sp : list) {
    %>
        <tr align="center">
            <td><img src="anh/<%= sp.get("anh") %>" width="80"></td>
            <td><%= sp.get("tensp") %></td>
            <td><%= sp.get("soluong") %></td>
            <td><%= String.format("%,d", sp.get("dongia")) %>đ</td>
            <td><%= String.format("%,d", sp.get("thanhtien")) %>đ</td>
        </tr>
    <%
            }
        } else {
    %>
        <tr><td colspan="5" align="center">Không có sản phẩm nào trong đơn hàng này.</td></tr>
    <% } %>
</table>

<div style="text-align:center; margin-top:25px;">
    <a href="xemdonhang"
       style="background-color:#007bff; color:white; padding:10px 20px; border:none; border-radius:8px; text-decoration:none;">
       ← Quay lại danh sách đơn hàng
    </a>
</div>
