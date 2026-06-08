<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Change Password</title>

<style>
    body {
        margin: 0;
        padding: 0;
        background-color: #f0f4f8;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .form-container {
        background-color: #fff;
        padding: 30px 40px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        width: 100%;
        max-width: 400px;
    }

    h2 {
        text-align: center;
        color: #2e7d32;
        margin-bottom: 25px;
    }

    form label {
        display: block;
        margin-bottom: 8px;
        color: #333;
        font-weight: bold;
    }

    form input[type="password"],
    form input[type="submit"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
    }

    form input[type="submit"] {
        background-color: #4caf50;
        color: white;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    form input[type="submit"]:hover {
        background-color: #388e3c;
    }

    .message {
        text-align: center;
        font-size: 14px;
        margin-top: -10px;
    }

    .message.error {
        color: red;
    }

    .message.success {
        color: green;
    }
</style>
</head>
<body>
    <div class="form-container">
        <h2>Change Password</h2>

        <form action="authorityChangePassword" method="post">
            <label>Old Password:</label>
            <input type="password" name="oldPassword" required />

            <label>New Password:</label>
            <input type="password" name="newPassword" required />

            <input type="hidden" name="contact" value="<%= request.getAttribute("contact") %>" />

            <input type="submit" value="Change Password" />
        </form>

        <%
            String error = (String) request.getAttribute("error");
            String message = (String) request.getAttribute("message");
            if (error != null) {
        %>
            <p class="message error"><%= error %></p>
        <%
            } else if (message != null) {
        %>
            <p class="message success"><%= message %></p>
        <%
            }
        %>
    </div>
</body>
</html>
