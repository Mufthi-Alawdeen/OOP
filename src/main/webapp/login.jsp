<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Login - Event Management System</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background-color: #f8f9fa; }
    .login-card { max-width: 400px; margin: 100px auto; }
  </style>
</head>
<body>
<div class="container">
  <div class="login-card">
    <div class="card shadow">
      <div class="card-header text-center bg-primary text-white">
        <h4>Event Management System</h4>
      </div>
      <div class="card-body">
        <% if(request.getAttribute("error") != null) { %>
        <div class="alert alert-danger">
          <%= request.getAttribute("error") %>
        </div>
        <% } %>
        <% if(request.getAttribute("success") != null) { %>
        <div class="alert alert-success">
          <%= request.getAttribute("success") %>
        </div>
        <% } %>

        <form action="login" method="post">
          <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" name="username" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" required>
          </div>
          <button type="submit" class="btn btn-primary w-100">Login</button>
        </form>

        <p class="text-muted small mt-3 mb-0">
          Admins are redirected to user management, organizers to event management, and ticket users to bookings.
        </p>

        <div class="text-center mt-3">
          <p>Don't have an account? <a href="register.jsp">Register here</a></p>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>
