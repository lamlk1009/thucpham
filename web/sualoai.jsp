<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="model.loaisp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sửa loại sản phẩm</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f3faff;
        }
        .form-container {
            width: 350px;
            margin: 40px auto;
            background: white;
            padding: 20px;
            box-shadow: 0 0 8px rgba(0,0,0,0.1);
            border-radius: 10px;
        }
        h2 {
            text-align: center;
            background-color: #0d6efd;
            color: white;
            padding: 10px;
            border-radius: 8px;
        }
        input[type=text] {
            width: 100%;
            padding: 8px;
            margin: 6px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        input[type=submit], .btn-back {
            width: 100%;
            padding: 10px;
            background-color: #198754;
            color: white;
            border: none;
            border-radius: 4px;
            margin-top: 10px;
        }
        input[type=submit]:hover, .btn-back:hover {
            background-color: #157347;
        }
    </style>
</head>
<body>

<%
    loaisp l = (loaisp) request.getAttribute("loai");
%>

<div class="form-container">
    <h2>Sửa loại sản phẩm</h2>

    <form action="sualoai" method="post">
        <label>Mã loại:</label>
        <input type="text" name="maloai" value="<%= l.getMaloai() %>" readonly>

        <label>Tên loại:</label>
        <input type="text" name="tenloai" value="<%= l.getTenloai() %>" required>

        <input type="submit" value="Cập nhật">
    </form>

    <form action="dsloai" method="get">
        <button class="btn-back">⬅️ Quay lại danh sách</button>
    </form>
</div>

</body>
</html>
