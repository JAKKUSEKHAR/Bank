<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome | Pentagon Space Bank</title>
<style>
body {
  background: linear-gradient(135deg, #007ba7, #009fca);
  color: white;
  font-family: 'Segoe UI', sans-serif;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  flex-direction: column;
  text-align: center;
}

.container {
  background: rgba(255,255,255,0.15);
  padding: 40px 60px;
  border-radius: 20px;
  box-shadow: 0 8px 25px rgba(0,0,0,0.3);
  animation: fadeIn 1s ease;
}

h1 {
  font-size: 30px;
  margin-bottom: 15px;
}

p {
  font-size: 18px;
  margin: 5px 0;
}

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(30px); }
  to { opacity: 1; transform: translateY(0); }
}
</style>
<script>
  // Redirect to dashboard after 4 seconds
  setTimeout(() => {
    window.location.href = "dashboard.jsp";
  }, 7000);
</script>
</head>
<body>
<%
    Integer id = (Integer) session.getAttribute("id");
    String name = (String) session.getAttribute("name");
    String email = (String) session.getAttribute("email");
    Long phone = (Long) session.getAttribute("phone");
    Double balance = (Double) session.getAttribute("balance");

    if (id == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="container">
  <h1>Welcome, <%= name %> 🎉</h1>
  <p><strong>Account ID:</strong> <%= id %></p>
  <p><strong>Email:</strong> <%= email %></p>
  <p><strong>Phone:</strong> <%= phone %></p>
  <p><strong>Balance:</strong> ₹<%= balance %></p>
  <p style="margin-top:20px; font-style:italic;">Redirecting to your Dashboard...</p>
</div>
</body>
</html>
