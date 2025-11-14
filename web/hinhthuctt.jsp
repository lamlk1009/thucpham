<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Chọn hình thức thanh toán</title>
<link href="css/thanhtoan.css" rel="stylesheet" type="text/css"/>
<style>
    body {
        font-family: "Segoe UI", sans-serif;
        background: #f0fff0;
        text-align: center;
        padding-top: 50px;
    }
    .option {
        display: inline-block;
        border: 2px solid #2ecc71;
        border-radius: 10px;
        padding: 20px 40px;
        margin: 20px;
        cursor: pointer;
        transition: 0.3s;
    }
    .option:hover {
        background: #2ecc71;
        color: white;
    }
    button {
        margin-top: 30px;
        background: #2ecc71;
        border: none;
        color: white;
        padding: 10px 25px;
        border-radius: 8px;
        font-weight: bold;
        cursor: pointer;
    }
</style>
</head>
<body>

<h2>Chọn hình thức thanh toán</h2>

<form action="thanhtoan" method="post">
    <div>
        <label class="option">
            <input type="radio" name="phuongthuc" value="bank" required>
            💳 Thanh toán qua ngân hàng
        </label>
        <label class="option">
            <input type="radio" name="phuongthuc" value="cod">
            💵 Thanh toán khi nhận hàng
        </label>
    </div>
    <button type="submit">Xác nhận</button>
</form>

</body>
</html>
