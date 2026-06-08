<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Authority Dashboard</title>

<style>
    body {
        margin: 0;
        padding: 0;
        background: #f5f5f5;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .dashboard-container {
        background-color: #ffffff;
        padding: 40px 30px;
        border-radius: 12px;
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
        text-align: center;
        width: 100%;
        max-width: 400px;
    }

    h2 {
        color: #2e7d32;
        margin-bottom: 30px;
    }

    .dashboard-links {
        list-style: none;
        padding: 0;
        margin: 0;
    }

    .dashboard-links a {
        display: block;
        margin: 10px 0;
        padding: 12px 18px;
        background-color: #4caf50;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 16px;
        transition: background-color 0.3s ease;
    }

    .dashboard-links a:hover {
        background-color: #388e3c;
    }
</style>
</head>

<body>
    <div class="dashboard-container">
        <h2>Authority Dashboard</h2>

        <div class="dashboard-links">
            <a href="showAuthorityChangePassword">Change Password</a>
            <a href="viewAuthorityReports">Update Action Status or Add Comment</a>
            <a href="authorityLogout">Logout</a>
        </div>
    </div>
</body>
</html>
