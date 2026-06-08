<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.cleanAir.model.Citizen_03_RegisterCitizen" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Registered Citizens - CleanAir Monitoring</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #e3f2fd, #ffffff);
        padding: 40px;
    }

    h2 {
        text-align: center;
        color: #1565c0;
        margin-bottom: 30px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background-color: #fff;
        box-shadow: 0 4px 8px rgba(0,0,0,0.05);
        border-radius: 8px;
        overflow: hidden;
    }

    th, td {
        padding: 12px 16px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #90caf9;
        color: #0d47a1;
    }

    tr:hover {
        background-color: #f1f8ff;
    }

    td[colspan="4"] {
        text-align: center;
        color: #777;
        font-style: italic;
        padding: 20px;
    }
</style>
</head>

<body>
    <h2>Registered Citizens</h2>

    <table>
        <tr>
            <th>Name</th>
            <th>Contact</th>
            <th>Email</th>
            <th>Address</th>
        </tr>
        <%
            List<Citizen_03_RegisterCitizen> citizens = (List<Citizen_03_RegisterCitizen>) request.getAttribute("citizens");
            if (citizens != null && !citizens.isEmpty()) {
                for (Citizen_03_RegisterCitizen c : citizens) {
        %>
        <tr>
            <td><%= c.getName() %></td>
            <td><%= c.getContact() %></td>
            <td><%= c.getEmail() %></td>
            <td><%= c.getAddress() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="4">No citizens found.</td>
        </tr>
        <%
            }
        %>
    </table>
</body>
</html>
