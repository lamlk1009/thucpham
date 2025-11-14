<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.sanpham"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết sản phẩm</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #6c63ff, #4cc9f0);
            margin: 0;
            padding: 40px;
            color: #333;
        }

        .detail-container {
            display: flex;
            gap: 35px;
            max-width: 900px;
            margin: auto;
            padding: 25px;
            background: #fff;
            border-radius: 18px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.25);
        }

        .detail-container img {
            width: 320px;
            border-radius: 12px;
            object-fit: cover;
            box-shadow: 0 0 8px rgba(0,0,0,0.2);
        }

        .detail-info h2 {
            margin: 0 0 10px 0;
            font-size: 28px;
            color: #333;
        }

        .detail-info p {
            font-size: 15px;
            margin: 6px 0;
        }

        /* 2 nút chính */
        .btn-group {
            margin-top: 20px;
        }

        .btn {
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            margin-right: 10px;
            transition: .25s;
        }

        .add-cart {
            background: #ff9f1c;
            color: #fff;
        }
        .add-cart:hover {
            background: #e18700;
        }

        .buy-now {
            background: #6c63ff;
            color: #fff;
        }
        .buy-now:hover {
            background: #524bd4;
        }

        .back-btn {
            display: inline-block;
            margin-top: 15px;
            font-size: 15px;
            text-decoration: none;
            color: #4cc9f0;
        }
        .back-btn:hover {
            text-decoration: underline;
        }

        /* Màu giá nổi bật */
        .price {
            font-size: 22px;
            font-weight: bold;
            color: #d00000;
            margin: 10px 0;
        }
    </style>
</head>
<body>
<%
    sanpham sp = (sanpham) request.getAttribute("sp");
    if (sp != null) {
%>

<div class="detail-container">
    <img src="anh/<%=sp.getAnh()%>" alt="<%=sp.getTensp()%>">

    <div class="detail-info">
        <h2><%=sp.getTensp()%></h2>

        <p><b>Mã sản phẩm:</b> <%=sp.getMasp()%></p>
        <p><b>Loại:</b> <%=sp.getMaloai()%></p>

        <p class="price"><%=String.format("%,.0f", sp.getGia())%>₫</p>

        <p><b>Đơn vị tính:</b> <%=sp.getDonvitinh()%></p>
        <p><b>Ngày SX:</b> <%=sp.getNgaysx()%></p>
        <p><b>Hạn SD:</b> <%=sp.getHansd()%></p>
        <p><b>Nhà cung cấp:</b> <%=sp.getMancc()%></p>

        <div class="btn-group">
            <!-- NÚT THÊM VÀO GIỎ -->
            <form action="giohang" method="post" style="display:inline;">
                <input type="hidden" name="masp" value="<%=sp.getMasp()%>">
                <button class="btn add-cart">🛒 Thêm vào giỏ hàng</button>
            </form>

            <!-- NÚT MUA NGAY -->
            <form action="muangay" method="post" style="display:inline;">
                <input type="hidden" name="masp" value="<%=sp.getMasp()%>">
                <button class="btn buy-now">⚡ Mua ngay</button>
            </form>
        </div>

        <a href="hienthisp?loai=tatca" class="back-btn">⬅ Quay lại</a>
    </div>
</div>

<% } else { %>
    <p>Không tìm thấy sản phẩm.</p>
<% } %>

</body>
</html>
