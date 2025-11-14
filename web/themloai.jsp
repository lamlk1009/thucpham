<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm loại sản phẩm</title>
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
        .error {
            color: red;
            text-align: center;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Thêm loại sản phẩm</h2>

    <form action="themloai" method="post">
        <label>Mã loại:</label>
        <input type="text" name="maloai" required>

        <label>Tên loại:</label>
        <input type="text" name="tenloai" required>

        <input type="submit" value="Thêm mới">
    </form>

    <form action="dsloai" method="get">
        <button class="btn-back">⬅️ Quay lại danh sách</button>
    </form>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <% } %>
</div>

</body>
</html>
