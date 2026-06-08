<%@ page import="java.util.List" %>
<%@ page import="com.cleanAir.model.Citizen_03_AddReport" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Pollution Reports</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f4f8;
            margin: 0;
            padding: 30px;
        }

        h2 {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }

        th {
            background-color: #a5d6a7;
            color: #2e7d32;
        }

        tr:hover {
            background-color: #f1f8e9;
        }

        td a {
            text-decoration: none;
            color: #d32f2f;
            font-weight: bold;
        }

        td a:hover {
            text-decoration: underline;
            color: #b71c1c;
        }

        .no-data {
            text-align: center;
            font-style: italic;
            color: #757575;
            padding: 20px;
        }
    </style>
</head>
<body>
    <h2>My Pollution Reports</h2>

    <table>
        <thead>
            <tr>
                <th>Location</th>
                <th>Type</th>
                <th>Description</th>
                <th>Date</th>
                <th>Status</th>
                <th>Comment</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Citizen_03_AddReport> reports = (List<Citizen_03_AddReport>) request.getAttribute("reportList");
                String contact = (String) request.getAttribute("citizenContact");

                boolean found = false;
                if (reports != null && contact != null) {
                    for (Citizen_03_AddReport r : reports) {
                        if (contact.equals(r.getCitizenContactId())) {
                            found = true;
            %>
            <tr>
                <td><%= r.getLocation() %></td>
                <td><%= r.getPollutionType() %></td>
                <td><%= r.getDescription() %></td>
                <td><%= r.getDate() %></td>
                <td><%= r.getStatus() %></td>
                <td><%= r.getComment() != null ? r.getComment() : "-" %></td>
                <td>
                    <a href="deleteReport?reportId=<%= r.getId() %>&contact=<%= contact %>" 
                       onclick="return confirm('Are you sure you want to delete this report?');">Delete</a>
                </td>
            </tr>
            <%
                        }
                    }
                }

                if (!found) {
            %>
            <tr>
                <td class="no-data" colspan="7">No reports found for your account.</td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</body>
</html>
