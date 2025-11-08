<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction Successful</title>
<style>
body {
    margin: 0;
    height: 100vh;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #e0f7fa, #ffffff);
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    text-align: center;
    background: white;
    padding: 50px 70px;
    border-radius: 20px;
    box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
    animation: pop 0.6s ease;
}

@keyframes pop {
    0% { transform: scale(0.7); opacity: 0; }
    100% { transform: scale(1); opacity: 1; }
}

.checkmark {
    width: 100px;
    height: 100px;
    border-radius: 50%;
    display: inline-block;
    position: relative;
    background: #28a745;
    animation: pulse 1.5s infinite;
}

@keyframes pulse {
    0% { box-shadow: 0 0 0 0 rgba(40,167,69, 0.5); }
    70% { box-shadow: 0 0 0 15px rgba(40,167,69, 0); }
    100% { box-shadow: 0 0 0 0 rgba(40,167,69, 0); }
}

.checkmark::after {
    content: '';
    position: absolute;
    left: 34px;
    top: 25px;
    width: 25px;
    height: 50px;
    border-right: 6px solid white;
    border-bottom: 6px solid white;
    transform: rotate(45deg);
}

h1 {
    color: #28a745;
    margin-top: 30px;
    font-size: 32px;
}

p {
    font-size: 18px;
    color: #333;
    margin-top: 10px;
}

button {
    margin-top: 25px;
    padding: 12px 30px;
    font-size: 16px;
    background-color: #007ba7;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background-color: #005f80;
}
</style>
</head>
<body>
<%
    String type = (String)session.getAttribute("type");
    Double amount = (Double)session.getAttribute("money");
    if (type == null) type = "Transaction";
    if (amount == null) amount = 0.0;
%>

<div class="container">
    <div class="checkmark"></div>
    <h1><%= type %> Successful!</h1>
    <p>₹<%= amount %> has been successfully processed.</p>
    <button onclick="window.location.href='dashboard.jsp'">Back to Dashboard</button>
</div>

</body>
</html>
