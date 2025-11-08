<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction Failed</title>
<style>
body {
    margin: 0;
    height: 100vh;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #ffeaea, #ffffff);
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

.crossmark {
    width: 100px;
    height: 100px;
    border-radius: 50%;
    display: inline-block;
    position: relative;
    background: #dc3545;
    animation: pulse 1.5s infinite;
}

@keyframes pulse {
    0% { box-shadow: 0 0 0 0 rgba(220,53,69,0.5); }
    70% { box-shadow: 0 0 0 15px rgba(220,53,69,0); }
    100% { box-shadow: 0 0 0 0 rgba(220,53,69,0); }
}

.crossmark::before, .crossmark::after {
    content: '';
    position: absolute;
    top: 30px;
    left: 48px;
    width: 6px;
    height: 40px;
    background-color: white;
    border-radius: 3px;
}
.crossmark::before {
    transform: rotate(45deg);
}
.crossmark::after {
    transform: rotate(-45deg);
}

h1 {
    color: #dc3545;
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
    background-color: #6c757d;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
}
button:hover {
    background-color: #5a6268;
}
</style>
</head>
<body>
<%
    String type = (String)session.getAttribute("type");
    String reason = (String)session.getAttribute("reason");
    if (type == null) type = "Transaction";
    if (reason == null) reason = "Unknown error occurred";
%>

<div class="container">
    <div class="crossmark"></div>
    <h1><%= type %> Failed!</h1>
    <p><%= reason %></p>
    <button onclick="window.location.href='dashboard.jsp'">Back to Dashboard</button>
</div>

</body>
</html>
