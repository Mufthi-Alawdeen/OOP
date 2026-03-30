<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  if(session.getAttribute("currentUser") == null) {
    response.sendRedirect("login.jsp");
    return;
  }
  model.User currentUser = (model.User) session.getAttribute("currentUser");
  if(!"ORGANIZER".equalsIgnoreCase(currentUser.getRole())) {
    response.sendRedirect("bookings");
    return;
  }
%>
<html>
<head>
  <title>Add New Event</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
  <div class="row justify-content-center">
    <div class="col-md-8">
      <div class="card shadow">
        <div class="card-header bg-primary text-white">
          <h4>Add New Event</h4>
        </div>
        <div class="card-body">
          <form action="addEvent" method="post">
            <div class="mb-3">
              <label class="form-label">Event Title</label>
              <input type="text" name="title" class="form-control" required>
            </div>
            <div class="mb-3">
              <label class="form-label">Date</label>
              <input type="date" name="date" class="form-control" required>
            </div>
            <div class="mb-3">
              <label class="form-label">Location</label>
              <input type="text" name="location" class="form-control" required>
            </div>
            <div class="mb-3">
              <label class="form-label">Description</label>
              <textarea name="description" class="form-control" rows="4" required></textarea>
            </div>
            <div class="mb-3">
              <label class="form-label">Created By</label>
              <input type="text" class="form-control" value="<%= currentUser.getUsername() %>" disabled>
            </div>

            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
              <a href="events" class="btn btn-secondary me-2">Cancel</a>
              <button type="submit" class="btn btn-success">Create Event</button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>
