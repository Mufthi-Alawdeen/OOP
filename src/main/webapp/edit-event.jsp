<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.EventDAO" %>
<%@ page import="model.Event" %>
<%@ page import="model.User" %>
<%
    if(session.getAttribute("currentUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    User currentUser = (User) session.getAttribute("currentUser");
    if(!"ORGANIZER".equalsIgnoreCase(currentUser.getRole())) {
        response.sendRedirect("bookings");
        return;
    }

    String idParam = request.getParameter("id");
    Event event = null;
    if(idParam != null) {
        try {
            int id = Integer.parseInt(idParam);
            EventDAO dao = new EventDAO(application.getRealPath("/data"));
            for(Event e : dao.getAllEvents()) {
                if(e.getId() == id) {
                    event = e;
                    break;
                }
            }
        } catch(Exception ex) {}
    }

    if(event == null) {
        response.sendRedirect("events");
        return;
    }
    if(!currentUser.getUsername().equals(event.getOrganizer())) {
        response.sendRedirect("events");
        return;
    }
%>
<html>
<head>
    <title>Edit Event</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-warning text-dark">
                    <h4>Edit Event</h4>
                </div>
                <div class="card-body">
                    <form action="updateEvent" method="post">
                        <input type="hidden" name="id" value="<%= event.getId() %>">

                        <div class="mb-3">
                            <label class="form-label">Event Title</label>
                            <input type="text" name="title" value="<%= event.getTitle() %>" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Date</label>
                            <input type="date" name="date" value="<%= event.getDate() %>" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Location</label>
                            <input type="text" name="location" value="<%= event.getLocation() %>" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea name="description" class="form-control" rows="4" required><%= event.getDescription() %></textarea>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Created By</label>
                            <input type="text" value="<%= event.getOrganizer() %>" class="form-control" disabled>
                        </div>

                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <a href="events" class="btn btn-secondary me-2">Cancel</a>
                            <button type="submit" class="btn btn-warning">Update Event</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
