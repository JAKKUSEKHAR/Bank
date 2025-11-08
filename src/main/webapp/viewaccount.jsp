<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,javax.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Account | Pentagon Space Bank</title>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #e0f7fa, #ffffff);
    margin: 0;
    padding: 0;
}

.container {
    width: 480px;
    margin: 100px auto;
    background: white;
    padding: 40px;
    border-radius: 20px;
    box-shadow: 0px 8px 20px rgba(0,0,0,0.15);
    text-align: center;
    transition: 0.3s ease;
}

.container:hover {
    transform: translateY(-5px);
    box-shadow: 0px 12px 25px rgba(0,0,0,0.2);
}

h2 {
    color: #007ba7;
    margin-bottom: 25px;
    font-size: 26px;
}

.details {
    text-align: left;
    margin-top: 20px;
    font-size: 18px;
    line-height: 1.8;
}

.details b {
    color: #007ba7;
}

.balance-box {
    margin: 25px auto;
    background-color: #007ba7;
    color: white;
    padding: 20px;
    border-radius: 15px;
    font-size: 22px;
    font-weight: 600;
    box-shadow: 0 5px 15px rgba(0,123,167,0.3);
    animation: fadeIn 1.5s ease;
}

@keyframes fadeIn {
    from { opacity: 0; transform: scale(0.9); }
    to { opacity: 1; transform: scale(1); }
}

button, a.btn {
    display: inline-block;
    background-color: #007ba7;
    color: white;
    border: none;
    border-radius: 10px;
    padding: 12px 25px;
    font-size: 16px;
    text-decoration: none;
    margin: 10px 5px;
    cursor: pointer;
    transition: background-color 0.3s, transform 0.2s;
}

button:hover, a.btn:hover {
    background-color: #005f80;
    transform: scale(1.05);
}

.dashboard-btn {
    background-color: #005f80;
}

.icon {
    font-size: 22px;
    margin-right: 10px;
}
</style>
</head>
<body>
<div class="container">
    <h2>Account Details</h2>
    <%
        String name = (String) session.getAttribute("name");
        String email = (String) session.getAttribute("email");
        Integer accountId = (Integer) session.getAttribute("id");
        Double balance = (Double) session.getAttribute("balance");
    %>

    <div class="details">
        <p><b>Account ID:</b> <%= accountId != null ? accountId : "Not Available" %></p>
        <p><b>Name:</b> <%= name %></p>
        <p><b>Email:</b> <%= email %></p>
    </div>

    <div class="balance-box">
        💰 Balance: ₹<%= balance != null ? String.format("%.2f", balance) : "0.00" %>
    </div>

    <div>
        <a href="deposit.jsp" class="btn">Deposit</a>
        <a href="withdraw.jsp" class="btn">Withdraw</a>
        <a class="btn" id="transactionhistorybutton">History</a>
        <a href="dashboard.jsp" class="btn dashboard-btn">← Dashboard</a>
    </div>
    <script>
    document.getElementById("transactionhistorybutton").onclick = () => 
    location.href = "<%= request.getContextPath() %>/transactionhistoryservlet";
    </script>
</div>
</body>
</html>
