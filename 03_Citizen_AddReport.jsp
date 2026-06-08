<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Add Pollution Report</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f1f8e9;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .form-container {
        background-color: #ffffff;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        width: 450px;
    }

    .form-container h2 {
        text-align: center;
        color: #2e7d32;
        margin-bottom: 25px;
    }

    input[type="text"],
    input[type="date"],
    textarea,
    select {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 8px;
        box-sizing: border-box;
        font-size: 16px;
    }

    textarea {
        resize: vertical;
    }

    input[type="submit"] {
        background-color: #66bb6a;
        color: white;
        padding: 12px 20px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 16px;
        width: 100%;
    }

    input[type="submit"]:hover {
        background-color: #388e3c;
    }

    label {
        font-weight: bold;
    }
</style>
</head>
<body>

<div class="form-container">
    <h2>Add Pollution Report</h2>
    <form action="addPollutionReport" method="post">
        <label>Contact ID:</label>
        <input type="text" name="citizenContactId" required>

        <label>Location:</label>
        <input type="text" name="location" required>

        <label>Pollution Type:</label>
        <select name="pollutionType">
            <option value="Air">Air</option>
            <option value="Water">Water</option>
            <option value="Noise">Noise</option>
        </select>

        <label>Description:</label>
        <textarea name="description" rows="4" required></textarea>

        <label>Date:</label>
        <input type="date" name="date" required>

        <input type="submit" value="Submit Report">
    </form>
</div>

</body>
</html>
