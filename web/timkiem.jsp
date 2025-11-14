<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, model.sanpham"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Kết quả tìm kiếm</title>
    <link rel="stylesheet" href="css/trangchu.css"/>
</head>
<body>

<h2 style="text-align:center; margin-top:20px;">Kết quả tìm kiếm</h2>

<div class="product-container">
    <%
        String keyword = request.getParameter("tensp");
        if (keyword != null && !keyword.trim().isEmpty()) {
            dao.daospdao = new dao.daosp();
            List<sanpham> list = dao.timTheoTen(keyword);

            if (list != null && !list.isEmpty()) {
                for (sanpham sp : list) {
    %>
                    <div class="product-card">
                        <img src="anh/<%=sp.getAnh()%>" alt="<%=sp.getTensp()%>">
                        <h4><%=sp.getTensp()%></h4>
                        <p><b><%=String.format("%,.0f", sp.getGia())%>₫</b></p>
                        <div class="btn-group">
                            <button class="buy-btn">Mua</button>
                            <a href="chitietsp?id=<%=sp.getMasp()%>" class="detail-btn">Chi tiết</a>
                        </div>
                    </div>
    <%
                }
            } else {
    %>
                <p style="text-align:center;">Không tìm thấy sản phẩm nào phù hợp.</p>
    <%
            }
        } else {
    %>
            <p style="text-align:center;">Bạn chưa nhập từ khóa tìm kiếm.</p>
    <%
        }
    %>
</div>

</body>
</html>
