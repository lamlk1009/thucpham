<%-- 
    Document   : danhsachsp
    Created on : Oct 8, 2025
    Author     : pc
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.sanpham"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Danh sách sản phẩm</title>
        <link href="css/ds.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <h2>📦 DANH SÁCH SẢN PHẨM</h2>

        <div class="btn-top">
            <a class="button add-btn" href="themsp.jsp">➕ Thêm sản phẩm</a>
            <a class="button home-btn" href="giaodien.jsp">🏠 Trang chủ</a>
        </div>

        <table border="1" cellpadding="8" cellspacing="0">
            <tr>
                <th>Mã SP</th>
                <th>Tên SP</th>
                <th>Mã loại</th>
                <th>Giá</th>
                <th>Đơn vị tính</th>
                <th>Ngày SX</th>
                <th>Hạn SD</th>
                <th>Mã NCC</th>
                <th>Số lượng</th>
                <th>Ảnh</th>
                <th>Hành động</th>
            </tr>

            <%
                List<sanpham> ds = (List<sanpham>) request.getAttribute("dsSP");
                if (ds != null && !ds.isEmpty()) {
                    for (sanpham s : ds) {
            %>
            <tr>
                <td><%= s.getMasp() %></td>
                <td><%= s.getTensp() %></td>
                <td><%= s.getMaloai() %></td>
                <td><%= s.getGia() %></td>
                <td><%= s.getDonvitinh() %></td>
                <td><%= s.getNgaysx() %></td>
                <td><%= s.getHansd() %></td>
                <td><%= s.getMancc() %></td>
                <td><%= s.getSoluong() %></td>
                <td>
                    <% if (s.getAnh() != null && !s.getAnh().isEmpty()) { %>
                        <img src="anh/<%= s.getAnh() %>" width="80" height="80">
                    <% } else { %>
                        <i>Không có ảnh</i>
                    <% } %>
                </td>
                <td>
                    <a class="button edit-btn" href="sua?masp=<%= s.getMasp() %>">✏ Sửa</a>
                    <a class="button delete-btn" 
                       href="dssanpham?action=delete&masp=<%= s.getMasp() %>"
                       onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này không?');">
                        🗑 Xóa
                    </a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr><td colspan="11">Không có sản phẩm nào trong danh sách.</td></tr>
            <%
                }
            %>
        </table>
    </body>
</html>
