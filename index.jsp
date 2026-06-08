<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>CleanAir Monitoring System</title>

<style>
    body, html {
        margin: 0;
        padding: 0;
        height: 100%;
    }

    body {
        background: linear-gradient(to right, #e0f7fa, #ffffff);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .container {
        text-align: center;
        padding-top: 100px;
    }

    h1 {
        color: #004d40;
        font-size: 32px;
        text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
    }

    .button-group {
        margin-top: 50px;
    }

    .btn {
        display: inline-block;
        padding: 14px 28px;
        margin: 10px;
        background-color: #26a69a;
        color: white;
        text-decoration: none;
        border: none;
        border-radius: 30px;
        font-size: 16px;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        transition: all 0.3s ease-in-out;
    }

    .btn:hover {
        background-color: #00796b;
        transform: scale(1.05);
    }

    footer {
        position: fixed;
        bottom: 10px;
        width: 100%;
        text-align: center;
        color: #555;
        font-size: 14px;
        font-style: italic;
    }
</style>
</head>

<body>
    <div class="container">
        <h1>Welcome to CleanAir Monitoring System</h1>

        <div class="button-group">
            <a href="01_Admin_Login" class="btn">Admin Login</a>
            <a href="02_Authority_Login" class="btn">Authority Login</a>
            <a href="03_Citizen_Login" class="btn">Citizen Login</a>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 CleanAir Monitoring Project | Developed by Divya Khairnar</p>
    </footer>
</body>
</html>
