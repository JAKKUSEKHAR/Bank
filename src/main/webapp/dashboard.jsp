<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f3f6f9;
    } 

    /* Navbar */
    nav {
        height: 80px;
        background: linear-gradient(90deg, #007ba7, #009fca);
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 0 60px;
        color: white;
        box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
    }

    #bank-logo {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    #bank-logo h1 {
        margin: 0;
        font-size: 26px;
        font-weight: 700;
        letter-spacing: 1px;
    }

    #user-welcome {
        font-size: 20px;
        font-weight: 500;
        margin-right: 30px;
        color: #ffeb99;
    }

    #contents {
        display: flex;
        gap: 25px;
        align-items: center;
    }

    #contents a {
        text-decoration: none;
        color: white;
        font-size: 18px;
        font-weight: 500;
        transition: color 0.3s ease, transform 0.2s ease;
    }

    #contents a:hover {
        color: #ffdd57;
        transform: scale(1.1);
    }

    /* Main Section */
    #main {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: calc(100vh - 80px);
        padding: 40px;
        background: linear-gradient(135deg, #e0f7fa, #ffffff);
    }

    .card-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
        gap: 35px;
        width: 80%;
        max-width: 900px;
    }

    .action-card {
        background-color: white;
        border-radius: 18px;
        box-shadow: 0px 8px 20px rgba(0,0,0,0.15);
        text-align: center;
        padding: 35px 25px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .action-card:hover {
        transform: translateY(-7px);
        box-shadow: 0px 12px 25px rgba(0,0,0,0.25);
    }

    .action-card h2 {
        color: #007ba7;
        margin-bottom: 25px;
    }

    button {
        background-color: #007ba7;
        color: white;
        border: none;
        border-radius: 10px;
        padding: 12px 25px;
        font-size: 17px;
        cursor: pointer;
        transition: background-color 0.3s ease, transform 0.2s ease;
    }

    button:hover {
        background-color: #005f80;
        transform: scale(1.08);
    }

    button:active {
        transform: scale(0.96);
    }

    footer {
        text-align: center;
        padding: 15px;
        font-size: 14px;
        color: #555;
        background-color: #f3f6f9;
        border-top: 1px solid #ccc;
    }
</style>
</head>
<body>
<%
    String email = (String) session.getAttribute("email");
    String pass = (String) session.getAttribute("pass");
    String name = (String) session.getAttribute("name");
%>
    
<nav>
    <div id="bank-logo">
        <h1>Pentagon Space Bank</h1>
    </div>
    <div id="contents">
        <a href="home.jsp">Home</a>
        <a href="about.jsp">About</a>
        <a href="profile.jsp">Profile</a>
        <a href="logout.jsp">Logout</a>
    </div>
    <div id="user-welcome">Welcome, <%= name %></div>
</nav>

<div id="main">
    <div class="card-container">
        <div class="action-card">
            <h2>Withdraw Money</h2>
            <button id="withdrawbutton">Withdraw</button>
        </div>
        <div class="action-card">
            <h2>Deposit Funds</h2>
            <button id="depositbutton">Deposit</button>
        </div>
        <div class="action-card">
            <h2>Transfer Money</h2>
            <button id="transfermoneybutton">Transfer</button>
        </div>
        <div class="action-card">
            <h2>View Account</h2>
            <button id="viewaccountbutton">View Account</button>
        </div>
        <div class="action-card" style="grid-column: span 2;">
            <h2>Transaction History</h2>
            <button id="transactionhistorybutton" >View History</button>
        </div>
    </div>
</div>

<footer>
    &copy; 2025 Pentagon Space Bank. All Rights Reserved.
</footer>

<script>
document.getElementById("withdrawbutton").onclick = () => location.href = "withdraw.jsp";
document.getElementById("depositbutton").onclick = () => location.href = "deposit.jsp";
document.getElementById("transfermoneybutton").onclick = () => location.href = "transfer.jsp";
document.getElementById("viewaccountbutton").onclick = () => location.href = "viewaccount.jsp";
document.getElementById("transactionhistorybutton").onclick = () => 
location.href = "<%= request.getContextPath() %>/transactionhistoryservlet";
</script>

</body>
</html>
