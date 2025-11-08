<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About - Pentagon Space Bank</title>
<style>
body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #e0f7fa, #ffffff);
}
nav {
    height: 75px;
    background-color: #007ba7;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 60px;
    color: white;
    box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
}
#logo h1 {
    margin: 0;
    font-size: 26px;
    font-weight: 600;
    letter-spacing: 1px;
}
#contents a {
    text-decoration: none;
    color: white;
    margin-left: 25px;
    font-size: 18px;
    transition: color 0.3s;
}
#contents a:hover {
    color: #ffdd57;
}
.container {
    max-width: 900px;
    margin: 80px auto;
    background: white;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0px 6px 15px rgba(0,0,0,0.1);
}
h2 {
    color: #007ba7;
    text-align: center;
    margin-bottom: 20px;
}
p {
    font-size: 17px;
    color: #333;
    line-height: 1.8;
}
.highlight {
    color: #007ba7;
    font-weight: 600;
}
</style>
</head>
<body>
<nav>
    <div id="logo"><h1>Pentagon Space Bank</h1></div>
    <div id="contents">
        <a href="home.jsp">Home</a>
        <a href="about.jsp">About</a>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="logout.jsp">Logout</a>
    </div>
</nav>

<div class="container">
    <h2>About Pentagon Space Bank</h2>
    <p>
        <span class="highlight">Pentagon Space Bank</span> is a modern digital banking platform developed 
        to provide users with seamless, secure, and efficient banking experiences. 
        The system enables customers to perform essential banking operations such as 
        deposits, withdrawals, fund transfers, and account inquiries — all in a few clicks.
    </p>

    <p>
        Built using <span class="highlight">Java EE, JSP, Servlets, and JDBC</span>, 
        the application emphasizes simplicity, speed, and security. 
        It demonstrates a robust client-server architecture where user-friendly interfaces 
        are integrated with secure backend logic to handle transactions effectively.
    </p>

    <p>
        This project aims to reflect the principles of professional online banking, 
        combining both functionality and a clean, elegant design — 
        proudly crafted as part of the <span class="highlight">MCA Full Stack Java Project</span>.
    </p>
</div>
</body>
</html>
