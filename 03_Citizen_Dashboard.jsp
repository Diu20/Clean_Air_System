<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Citizen Dashboard</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #e8f5e9;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .dashboard-box {
        background-color: #ffffff;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        text-align: center;
        width: 400px;
    }

    .dashboard-box h2 {
        color: #2e7d32;
        margin-bottom: 25px;
    }

    ul {
        list-style-type: none;
        padding: 0;
    }

    ul li {
        margin: 15px 0;
    }

    a {
        text-decoration: none;
        color: #1b5e20;
        font-size: 18px;
        background-color: #c8e6c9;
        padding: 10px 20px;
        border-radius: 8px;
        display: inline-block;
        transition: background-color 0.3s ease;
    }

    a:hover {
        background-color: #81c784;
        color: #fff;
    }
</style>
</head>
<body>

<div class="dashboard-box">
    <h2>Welcome to Citizen Dashboard</h2>

    <ul>
        <li><a href="03_Citizen_Register">Register</a></li>
        <li><a href="03_Citizen_AddReport">Add Pollution Report</a></li>
        <li>
            <a href="viewCitizenReports?contact=<%= request.getAttribute("citizenContact") %>">
                My Pollution Reports
            </a>
        </li>
        <li><a href="citizenLogout">Logout</a></li>
    </ul>
</div>

</body>
</html>
