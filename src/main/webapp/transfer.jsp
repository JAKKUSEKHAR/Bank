<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transfer Money</title>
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
<div class="container">
    <h2>Transfer Money</h2>
    <form action="TransferServlet" method="post">
        <label>Receiver Account Number:</label>
        <input type="text" name="receiver" placeholder="Enter Receiver Account ID" required>

        <label>Amount:</label>
        <input type="number" name="amount" placeholder="Enter Amount" required>

        <button type="submit">Transfer</button>
    </form>

    <a href="dashboard.jsp" class="dashboard-btn">← Go to Dashboard</a>
</div>
</body>
</html>
