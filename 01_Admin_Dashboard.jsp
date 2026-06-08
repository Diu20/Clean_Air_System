<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Dashboard - CleanAir Monitoring</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #f1f8e9, #ffffff);
        min-height: 100vh;
    }

    .dashboard-container {
        width: 90%;
        max-width: 600px;
        margin: 60px auto;
        background-color: #ffffff;
        padding: 40px;
        border-radius: 12px;
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
        text-align: center;
    }

    h2 {
        color: #2e7d32;
        margin-bottom: 30px;
    }

    ul {
        list-style-type: none;
        padding: 0;
    }

    ul li, a {
        margin: 15px 0;
    }

    a {
        display: inline-block;
        text-decoration: none;
        color: white;
        background-color: #66bb6a;
        padding: 12px 20px;
        border-radius: 8px;
        transition: background-color 0.3s ease;
        font-weight: 500;
        width: 80%;
        max-width: 300px;
    }

    a:hover {
        background-color: #388e3c;
    }

    li {
        margin-bottom: 10px;
    }
</style>
</head>

<body>
    <div class="dashboard-container">
        <h2>Welcome to Admin Dashboard</h2>

        <ul>
            <li><a href="01_Admin_AddAuthority">Add Authority</a></li>
            <li><a href="adminViewAuthority">View Authorities</a></li>
            <li><a href="viewAllCitizens">View All Citizens</a></li>
            <li><a href="viewAllReports">View All Pollution Reports</a></li>
            <li><a href="authorityLogout">Logout</a></li>
        </ul>
    </div>
</body>
</html>
