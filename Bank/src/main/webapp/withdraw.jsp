<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Withdraw Money - Pentagon Space Bank</title>
<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #e0f7fa, #ffffff);
    margin: 0;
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

/* Main Container */
.container {
    width: 420px;
    margin: 100px auto;
    background: white;
    padding: 40px;
    border-radius: 20px;
    box-shadow: 0px 10px 25px rgba(0,0,0,0.15);
    text-align: center;
    transition: transform 0.3s ease;
}

.container:hover {
    transform: translateY(-5px);
}

h2 {
    text-align: center;
    color: #007ba7;
    margin-bottom: 25px;
    font-weight: 600;
}

label {
    font-weight: 600;
    color: #333;
    display: block;
    text-align: left;
    margin-bottom: 5px;
}

input {
    width: 100%;
    padding: 12px;
    margin-top: 5px;
    margin-bottom: 20px;
    font-size: 16px;
    border-radius: 10px;
    border: 1px solid #ccc;
    background-color: #f7fcfd;
    transition: border 0.3s ease, box-shadow 0.3s ease;
}

input:focus {
    border-color: #007ba7;
    outline: none;
    box-shadow: 0px 0px 8px rgba(0, 123, 167, 0.3);
}

button {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 10px;
    background-color: #007ba7;
    color: white;
    font-size: 17px;
    font-weight: 500;
    cursor: pointer;
    transition: background-color 0.3s ease, transform 0.2s ease;
}

button:hover {
    background-color: #005f80;
    transform: scale(1.05);
}

button:active {
    transform: scale(0.96);
}

.dashboard-btn {
    margin-top: 15px;
    background-color: #009fca;
}

.dashboard-btn:hover {
    background-color: #007ba7;
}

/* Footer */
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
    String name = (String) session.getAttribute("name");
    if (name == null) {
        response.sendRedirect("login.jsp");
    }
%>

<nav>
    <div id="bank-logo">
        <h1>Pentagon Space Bank</h1>
    </div>
    <div id="contents">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="profile.jsp">Profile</a>
        <a href="logout.jsp">Logout</a>
    </div>
    <div id="user-welcome">Hi, <%= name %></div>
</nav>

<div class="container">
    <h2>Withdraw Money</h2>
    <form action="WithdrawServlet" method="post">
        <label for="amount">Enter Amount:</label>
        <input type="number" id="amount" name="amount" placeholder="Enter amount to withdraw" required>
        <button type="submit">Withdraw</button>
        <button type="button" class="dashboard-btn" onclick="location.href='dashboard.jsp'">Back to Dashboard</button>
    </form>
</div>

<footer>
    &copy; 2025 Pentagon Space Bank. All Rights Reserved.
</footer>
</body>
</html>
