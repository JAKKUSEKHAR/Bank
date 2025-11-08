<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Pentagon Space Bank - Home</title>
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
.hero {
    text-align: center;
    padding: 100px 20px 50px;
}
.hero h1 {
    color: #007ba7;
    font-size: 40px;
    margin-bottom: 10px;
}
.hero p {
    font-size: 18px;
    color: #333;
}
.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 30px;
    max-width: 1000px;
    margin: 60px auto;
    padding: 0 20px;
}
.card {
    background: white;
    border-radius: 15px;
    box-shadow: 0px 6px 15px rgba(0,0,0,0.1);
    text-align: center;
    padding: 30px 20px;
    transition: transform 0.3s, box-shadow 0.3s;
}
.card:hover {
    transform: translateY(-5px);
    box-shadow: 0px 10px 20px rgba(0,0,0,0.2);
}
.card h3 {
    color: #007ba7;
}
button {
    background-color: #007ba7;
    color: white;
    border: none;
    border-radius: 8px;
    padding: 10px 20px;
    margin-top: 15px;
    cursor: pointer;
    font-size: 16px;
}
button:hover {
    background-color: #005f80;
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

<div class="hero">
    <h1>Welcome to Pentagon Space Bank</h1>
    <p>Your trusted partner for secure and modern banking.</p>
</div>

<div class="cards">
    <div class="card">
        <h3>Deposit Funds</h3>
        <p>Quickly deposit money into your account with ease and security.</p>
        <button onclick="location.href='deposit.jsp'">Deposit</button>
    </div>
    <div class="card">
        <h3>Transfer Money</h3>
        <p>Instantly send money to friends and family safely.</p>
        <button onclick="location.href='transfer.jsp'">Transfer</button>
    </div>
    <div class="card">
        <h3>Withdraw Cash</h3>
        <p>Withdraw your funds anytime from your account securely.</p>
        <button onclick="location.href='withdraw.jsp'">Withdraw</button>
    </div>
    <div class="card">
        <h3>View Account</h3>
        <p>Check your account details and recent transactions anytime.</p>
        <button onclick="location.href='viewaccount.jsp'">View Account</button>
    </div>
</div>
</body>
</html>
