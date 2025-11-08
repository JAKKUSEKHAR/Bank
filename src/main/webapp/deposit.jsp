<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Deposit Funds</title>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #e0f7fa, #ffffff);
    margin: 0;
}
.container {
    width: 450px;
    margin: 100px auto;
    background: white;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0px 8px 20px rgba(0,0,0,0.15);
    text-align: center;
}
h2 {
    color: #007ba7;
    margin-bottom: 25px;
}
label {
    font-size: 16px;
    color: #333;
    display: block;
    text-align: left;
    margin-top: 15px;
}
input, button {
    width: 100%;
    padding: 12px;
    margin-top: 10px;
    font-size: 16px;
    border-radius: 8px;
}
input {
    border: 1px solid #ccc;
}
button {
    border: none;
    background-color: #007ba7;
    color: white;
    cursor: pointer;
    transition: background-color 0.3s, transform 0.2s;
}
button:hover {
    background-color: #005f80;
    transform: scale(1.05);
}
.note {
    font-size: 13px;
    color: #555;
    margin-top: 10px;
}
.dashboard-btn {
    display: inline-block;
    background-color: #005f80;
    color: white;
    padding: 10px 20px;
    border-radius: 8px;
    text-decoration: none;
    margin-top: 20px;
    transition: 0.3s;
}
.dashboard-btn:hover {
    background-color: #00485e;
    transform: scale(1.05);
}
</style>
</head>
<body>
<%
    Integer accountId = (Integer) session.getAttribute("id");
    if (accountId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<div class="container">
    <h2>Deposit Funds</h2>
    <form action="DepositServlet" method="post">
        <!-- Hidden field for Account ID -->
        <input type="hidden" name="accountId" value="<%= accountId %>">

        <label>Amount:</label>
        <input type="number" name="amount" placeholder="Enter Amount" required>

        <button type="submit">Deposit</button>
        <div class="note">
            * Your Account ID is linked automatically.
        </div>
    </form>

    <a href="dashboard.jsp" class="dashboard-btn">← Go to Dashboard</a>
</div>
</body>
</html>
