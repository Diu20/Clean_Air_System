<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.cleanAir.model.Citizen_03_AddReport" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>All Pollution Reports</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f4f8;
        padding: 30px;
    }

    h2 {
        text-align: center;
        color: #2e7d32;
        margin-bottom: 20px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin: 0 auto;
        background-color: #fff;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }

    th, td {
        padding: 12px 15px;
        border: 1px solid #ccc;
        text-align: center;
    }

    th {
        background-color: #4caf50;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    tr:hover {
        background-color: #e0f7fa;
    }

    a {
        text-decoration: none;
        color: #1976d2;
        font-weight: bold;
    }

    a:hover {
        text-decoration: underline;
    }

    .no-data {
        text-align: center;
        margin-top: 40px;
        font-size: 18px;
        color: #888;
    }
</style>

</head>
<body>

<h2>All Pollution Reports</h2>

<%
    List<Citizen_03_AddReport> reportList = (List<Citizen_03_AddReport>) request.getAttribute("reportList");
    if (reportList != null && !reportList.isEmpty()) {
%>

    <table>
        <tr>
            <th>Report ID</th>
            <th>Citizen Contact</th>
            <th>Location</th>
            <th>Type</th>
            <th>Description</th>
            <th>Date</th>
            <th>Status</th>
            <th>Comment</th>
            <th>Action</th>
        </tr>

        <%
            for (Citizen_03_AddReport report : reportList) {
        %>
            <tr>
                <td><%= report.getId() %></td>
                <td><%= report.getCitizenContactId() %></td>
                <td><%= report.getLocation() %></td>
                <td><%= report.getPollutionType() %></td>
                <td><%= report.getDescription() %></td>
                <td><%= report.getDate() %></td>
                <td><%= report.getStatus() %></td>
                <td><%= report.getComment() %></td>
                <td><a href="editReport?id=<%= report.getId() %>">Update</a></td>
            </tr>
        <%
            }
        %>
    </table>

<%
    } else {
%>
    <p class="no-data">No reports found.</p>
<%
    }
%>

</body>
</html>
