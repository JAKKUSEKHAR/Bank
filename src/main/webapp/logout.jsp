<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  session.invalidate();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logout | Pentagon Space Bank</title>
<style>
  body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #003366, #0099cc);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
  }

  .logout-box {
    background: white;
    padding: 50px 60px;
    border-radius: 20px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
    text-align: center;
    width: 400px;
  }

  h2 {
    color: #003366;
    margin-bottom: 20px;
  }

  p {
    color: #333;
    margin-bottom: 30px;
  }

  a.btn {
    background-color: #0099cc;
    color: white;
    text-decoration: none;
    padding: 12px 25px;
    border-radius: 10px;
    font-weight: bold;
    transition: 0.3s;
  }

  a.btn:hover {
    background-color: #007ba7;
    transform: scale(1.05);
  }
</style>
</head>
<body>
  <div class="logout-box">
    <h2>You have been logged out</h2>
    <p>Thank you for banking with Pentagon Space Bank.</p>
    <a href="index.html" class="btn">Return to Home</a>
  </div>
</body>
</html>
