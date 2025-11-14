<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập / Đăng ký</title>
    <link href="css/test.css" rel="stylesheet" type="text/css"/>
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background: linear-gradient(to right, #a8e063, #56ab2f);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background: white;
            padding: 30px 40px;
            border-radius: 15px;
            width: 400px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #2e7d32;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        input {
            margin: 10px 0;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        button {
            background-color: #2ecc71;
            color: white;
            border: none;
            padding: 10px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 10px;
        }

        button:hover {
            background-color: #27ae60;
        }

        .toggle-link {
            text-align: center;
            margin-top: 10px;
            color: #007acc;
            cursor: pointer;
        }

        .message {
            text-align: center;
            color: red;
            font-weight: 500;
        }
    </style>
</head>
<body>

<div class="container">
    <h2 id="formTitle">Đăng nhập</h2>

    <form id="loginForm" action="dangnhap" method="post">
        <input type="text" name="user" placeholder="Tên đăng nhập" required>
        <input type="password" name="pass" placeholder="Mật khẩu" required>
        <button type="submit">Đăng nhập</button>
        <p class="toggle-link" onclick="showRegister()">Chưa có tài khoản? Đăng ký</p>
    </form>

    <form id="registerForm" action="dangky" method="post" style="display:none;">
        <input type="text" name="user" placeholder="Tên đăng nhập" required>
        <input type="password" name="pass" placeholder="Mật khẩu" required>
        <input type="text" name="tenkh" placeholder="Tên khách hàng" required>
        <input type="text" name="diachi" placeholder="Địa chỉ" required>
        <input type="text" name="sdt" placeholder="Số điện thoại" required>
        <button type="submit">Đăng ký</button>
        <p class="toggle-link" onclick="showLogin()">Đã có tài khoản? Đăng nhập</p>
    </form>

    <p class="message">
        <%= request.getAttribute("message") != null ? request.getAttribute("message") : "" %>
    </p>
</div>

<script>
function showRegister() {
    document.getElementById("loginForm").style.display = "none";
    document.getElementById("registerForm").style.display = "flex";
    document.getElementById("formTitle").innerText = "Đăng ký";
}

function showLogin() {
    document.getElementById("registerForm").style.display = "none";
    document.getElementById("loginForm").style.display = "flex";
    document.getElementById("formTitle").innerText = "Đăng nhập";
}
</script>

</body>
</html>
