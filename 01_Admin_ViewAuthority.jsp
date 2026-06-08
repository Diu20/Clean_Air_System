<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.cleanAir.model.Admin_01_AddAuthority" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Authority List - CleanAir Monitoring</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #e8f5e9, #ffffff);
        padding: 40px;
    }

    h2 {
        text-align: center;
        color: #2e7d32;
        margin-bottom: 30px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background-color: white;
        box-shadow: 0 4px 8px rgba(0,0,0,0.05);
        border-radius: 8px;
        overflow: hidden;
    }

    th, td {
        padding: 12px 16px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }

    thead {
        background-color: #a5d6a7;
        color: #1b5e20;
    }

    tbody tr:hover {
        background-color: #f1f8e9;
    }

    .delete-button {
        color: white;
        background-color: #e53935;
        padding: 8px 14px;
        text-decoration: none;
        border-radius: 6px;
        font-size: 14px;
        transition: background-color 0.3s ease;
    }

    .delete-button:hover {
        background-color: #b71c1c;
    }

    td[colspan="5"] {
        text-align: center;
        padding: 20px;
        color: #777;
    }
</style>
</head>

<body>
	<h2>Authority List</h2>
	<table>
    <thead>
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Contact</th>
            <th>Department</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <%
            List<Admin_01_AddAuthority> allAuthorities = (List<Admin_01_AddAuthority>) request.getAttribute("authorityList");
            if (allAuthorities != null && !allAuthorities.isEmpty()) {
                for (Admin_01_AddAuthority a : allAuthorities) {
        %>
        <tr>
            <td><%= a.getName() %></td>
            <td><%= a.getEmail() %></td>
            <td><%= a.getContact() %></td>
            <td><%= a.getDepartment() %></td>
            <td>
                <a href="deleteAuthority?contact=<%= a.getContact() %>" class="delete-button"
                   onclick="return confirm('Are you sure you want to delete this authority?');">
                   Delete
                </a>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="5">No authorities found.</td>
        </tr>
        <%
            }
        %>
    </tbody>
</table>

</body>
</html>
