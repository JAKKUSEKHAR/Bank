<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.pentagon.model.Transaction" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction History</title>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #e0f7fa, #ffffff);
    margin: 0;
    padding: 0;
}

.container {
    width: 80%;
    margin: 60px auto;
    background: white;
    border-radius: 15px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
    padding: 30px;
}

h1 {
    text-align: center;
    color: #007ba7;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 30px;
}

th, td {
    padding: 12px 15px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

th {
    background-color: #007ba7;
    color: white;
}

tr:hover {
    background-color: #f1f1f1;
}

button {
    margin-top: 20px;
    background-color: #007ba7;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 8px;
    cursor: pointer;
    display: block;
    margin-left: auto;
}

button:hover {
    background-color: #005f80;
}
</style>
</head>
<body>
<div class="container">
    <h1>Transaction History</h1>

    <table>
        <tr>
            <th>Transaction ID</th>
            <th>Type</th>
            <th>Amount (₹)</th>
            <th>Account Number</th>
            <th>Date &amp; Time</th>
        </tr>
        <%
        @SuppressWarnings("unchecked")
            List<Transaction> transactions = (List<Transaction>) request.getAttribute("transactions");
            if (transactions != null && !transactions.isEmpty()) {
                for (Transaction txn : transactions) {
        %>
        <tr>
            <td><%= txn.getTxnId() %></td>
            <td><%= txn.getType() %></td>
            <td><%= txn.getAmount() %></td>
            <td><%= txn.getAccnum() %></td>
            <td><%= txn.getDate() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr><td colspan="5">No transactions found.</td></tr>
        <%
            }
        %>
    </table>

    <button onclick="window.location.href='dashboard.jsp'">Back to Dashboard</button>
</div>
</body>
</html>
