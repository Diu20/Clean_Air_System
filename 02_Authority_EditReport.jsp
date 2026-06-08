<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="com.cleanAir.model.Citizen_03_AddReport" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Edit Pollution Report</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f4f8;
        margin: 0;
        padding: 40px;
    }

    h2 {
        text-align: center;
        color: #2e7d32;
        margin-bottom: 30px;
    }

    form {
        width: 50%;
        margin: 0 auto;
        padding: 25px;
        background-color: #ffffff;
        box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
        border-radius: 10px;
    }

    label {
        display: block;
        margin-bottom: 6px;
        font-weight: bold;
        color: #333;
    }

    input[type="text"],
    textarea,
    select {
        width: 100%;
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 6px;
        box-sizing: border-box;
        font-size: 14px;
    }

    input[readonly],
    textarea[readonly] {
        background-color: #f1f1f1;
        cursor: not-allowed;
    }

    input[type="submit"] {
        background-color: #4caf50;
        color: white;
        padding: 10px 18px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 16px;
    }

    input[type="submit"]:hover {
        background-color: #388e3c;
    }

    p {
        text-align: center;
        color: red;
        font-weight: bold;
    }
</style>
</head>
<body>
<h2>Edit Pollution Report</h2>

<%
    Citizen_03_AddReport report = (Citizen_03_AddReport) request.getAttribute("report");
    if (report != null) {
%>

<form action="updateReport" method="post">
    <input type="hidden" name="reportId" value="<%= report.getId() %>" />

    <label>Location:</label>
    <input type="text" value="<%= report.getLocation() %>" readonly />

    <label>Type:</label>
    <input type="text" value="<%= report.getPollutionType() %>" readonly />

    <label>Description:</label>
    <textarea rows="4" readonly><%= report.getDescription() %></textarea>

    <label>Status:</label>
    <select name="status">
        <option value="Pending" <%= "Pending".equals(report.getStatus()) ? "selected" : "" %>>Pending</option>
        <option value="ActionComplete" <%= "ActionComplete".equals(report.getStatus()) ? "selected" : "" %>>ActionComplete</option>
    </select>

    <label>Action Comment:</label>
    <textarea name="comment" rows="4"><%= report.getComment() == null ? "" : report.getComment() %></textarea>

    <input type="submit" value="Update Report" />
</form>

<%
    } else {
%>
    <p>Report data not available.</p>
<%
    }
%>

</body>
</html>
