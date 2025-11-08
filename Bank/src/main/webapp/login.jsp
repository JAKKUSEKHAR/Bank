<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Login | Pentagon Space Bank</title>
  <style>
    /* Reset and base style */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: "Poppins", sans-serif;
    }

    body {
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background: linear-gradient(135deg, #003366, #0099cc);
    }

    .login-container {
      background: white;
      padding: 50px 60px;
      border-radius: 20px;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
      width: 380px;
      text-align: center;
    }

    .login-container h2 {
      color: #003366;
      margin-bottom: 30px;
      font-size: 26px;
    }

    form {
      display: flex;
      flex-direction: column;
      gap: 20px;
    }

    input {
      padding: 12px;
      border-radius: 8px;
      border: 1px solid #ccc;
      outline: none;
      font-size: 15px;
      transition: 0.3s;
    }

    input:focus {
      border-color: #0099cc;
      box-shadow: 0 0 5px rgba(0, 153, 204, 0.4);
    }

    .btn {
      background-color: #0099cc;
      color: white;
      padding: 12px;
      font-size: 16px;
      font-weight: bold;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      transition: 0.3s ease;
    }

    .btn:hover {
      background-color: #007ba7;
      transform: scale(1.05);
    }

    .extra-links {
      margin-top: 15px;
      display: flex;
      justify-content: space-between;
      font-size: 14px;
    }

    .extra-links a {
      text-decoration: none;
      color: #003366;
      font-weight: bold;
      transition: 0.3s;
    }

    .extra-links a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <div class="login-container">
      <% String name=(String)session.getAttribute("name");
      if(name==null)
      {
    	  name="Back!";
      }
      %>
    <h2>Welcome <%=name %></h2>

    <form action="login" method="post">
      <input type="email" name="email" placeholder="Email" required />
      <input type="password" name="password" placeholder="Password"  />

      <button type="submit" class="btn">Login</button>
    </form>

    <div class="extra-links">
      <a href="signup.html">Create Account</a>
      <a href="index.html">Home</a>
    </div>
  </div>
</body>
</html>
