<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile - Pentagon Space Bank</title>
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

    #bank-logo h1 {
        margin: 0;
        font-size: 26px;
        font-weight: 700;
        letter-spacing: 1px;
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

    #user-welcome {
        font-size: 20px;
        font-weight: 500;
        color: #ffeb99;
    }

    /* Main Layout */
    #main {
        display: flex;
        min-height: calc(100vh - 80px);
        background: linear-gradient(135deg, #e0f7fa, #ffffff);
    }

    /* Sidebar */
    .sidebar {
        width: 250px;
        background-color: white;
        box-shadow: 2px 0 10px rgba(0,0,0,0.1);
        padding: 30px 20px;
        display: flex;
        flex-direction: column;
        gap: 20px;
    }

    .sidebar h3 {
        color: #007ba7;
        text-align: center;
        margin-bottom: 15px;
    }

    .sidebar button {
        background-color: #007ba7;
        color: white;
        border: none;
        border-radius: 10px;
        padding: 12px;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s ease, transform 0.2s ease;
        width: 100%;
    }

    .sidebar button:hover {
        background-color: #005f80;
        transform: scale(1.05);
    }

    /* Profile Section */
    .profile-section {
        flex: 1;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 50px;
    }

    .profile-card {
        background-color: white;
        border-radius: 20px;
        box-shadow: 0px 10px 25px rgba(0,0,0,0.15);
        padding: 40px;
        max-width: 700px;
        width: 90%;
        text-align: center;
        transition: transform 0.3s ease;
    }

    .profile-card:hover {
        transform: translateY(-5px);
    }

    .profile-card img {
        width: 140px;
        height: 140px;
        border-radius: 50%;
        object-fit: cover;
        margin-bottom: 20px;
        border: 4px solid #007ba7;
    }

    .profile-card h2 {
        color: #007ba7;
        margin-bottom: 10px;
    }

    .profile-card p {
        color: #555;
        font-size: 17px;
        margin: 6px 0;
    }

    .info-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 15px 25px;
        text-align: left;
        margin-top: 25px;
    }

    .info-grid div {
        background-color: #f0f8fa;
        padding: 10px 15px;
        border-radius: 10px;
        box-shadow: 0px 2px 6px rgba(0,0,0,0.1);
    }

    .info-grid label {
        font-weight: bold;
        color: #333;
        display: block;
        margin-bottom: 5px;
    }

    .info-grid span {
        color: #007ba7;
        font-weight: 500;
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
    if (email == null || pass == null || name == null) {
        response.sendRedirect("login.jsp");
    }
%>

<nav>
    <div id="bank-logo">
        <h1>Pentagon Space Bank</h1>
    </div>
    <div id="contents">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="about.jsp">About</a>
        <a href="logout.jsp">Logout</a>
    </div>
    <div id="user-welcome">Hi, <%= name %></div>
</nav>

<div id="main">
    <!-- Sidebar -->
    <div class="sidebar">
        <h3>Quick Actions</h3>
        <button onclick="location.href='withdraw.jsp'">Withdraw</button>
        <button onclick="location.href='deposit.jsp'">Deposit</button>
        <button onclick="location.href='transfer.jsp'">Transfer</button>
        <button onclick="location.href='viewaccount.jsp'">View Account</button>
        <button  id="transactionhistorybutton">Transactions</button>
    </div>

    <!-- Profile Section -->
    <div class="profile-section">
        <div class="profile-card">
            <img src="https://media.istockphoto.com/id/1405788757/vector/user-profile-black-glyph-ui-icon.jpg?s=170667a&w=0&k=20&c=0X3-_BRICQ5yU9y7sGYCPLHAdG3wZga-QXxTQqfQmGk=" alt="User Photo">
            <h2><%= name %></h2>
            <p><i>Account Holder - Pentagon Space Bank</i></p>

            <div class="info-grid">
                <div>
                    <label>Email</label>
                    <span><%= email %></span>
                </div>
                <div>
                    <label>Password</label>
                    <span>********</span>
                </div>
                <div>
                    <label>Account Type</label>
                    <span>Savings Account</span>
                </div>
                <div>
                    <label>Customer ID</label>
                    <span>PSB-<%= (int)(Math.random()*9000+1000) %></span>
                </div>
                <div>
                    <label>Branch</label>
                    <span>Bangalore Main</span>
                </div>
                <div>
                    <label>Status</label>
                    <span>Active</span>
                </div>
            </div>
        </div>
    </div>
</div>

<footer>
    &copy; 2025 Pentagon Space Bank. All Rights Reserved.
</footer>
<script>
document.getElementById("transactionhistorybutton").onclick = () => 
location.href = "<%= request.getContextPath() %>/transactionhistoryservlet";
</script>
</body>
</html>
