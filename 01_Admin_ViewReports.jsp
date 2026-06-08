<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.cleanAir.model.Citizen_03_AddReport" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>All Pollution Reports - CleanAir Monitoring</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #f3e5f5, #ffffff);
        padding: 40px;
    }

    h2 {
        text-align: center;
        color: #6a1b9a;
        margin-bottom: 30px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background-color: #fff;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        border-radius: 10px;
        overflow: hidden;
    }

    th, td {
        padding: 12px 16px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #ce93d8;
        color: #4a148c;
    }

    tr:hover {
        background-color: #f3e5f5;
    }

    td[colspan="8"] {
        text-align: center;
        font-style: italic;
        color: #666;
        padding: 20px;
    }
</style>
</head>

<body>
    <h2>All Pollution Reports</h2>

    <table>
        <tr>
            <th>Report ID</th>
            <th>Contact</th>
            <th>Location</th>
            <th>Type</th>
            <th>Description</th>
            <th>Date</th>
            <th>Status</th>
            <th>Comment</th>
        </tr>
<%
    List<Citizen_03_AddReport> reports = (List<Citizen_03_AddReport>) request.getAttribute("reports");
    if (reports != null && !reports.isEmpty()) {
        for (Citizen_03_AddReport r : reports) {
%>
        <tr>
            <td><%= r.getId() %></td>
            <td><%= r.getCitizenContactId() %></td>
            <td><%= r.getLocation() %></td>
            <td><%= r.getPollutionType() %></td>
            <td><%= r.getDescription() %></td>
            <td><%= r.getDate() %></td>
            <td><%= r.getStatus() %></td>
            <td><%= r.getComment() %></td>
        </tr>
<%
        }
    } else {
%>
        <tr><td colspan="8">No reports found.</td></tr>
<%
    }
%>
    </table>
</body>
</html>
