<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Event" %>
<%@ page import="model.User" %>
<%
    if(session.getAttribute("currentUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    User currentUser = (User) session.getAttribute("currentUser");
    if("ADMIN".equalsIgnoreCase(currentUser.getRole())) {
        response.sendRedirect("users");
        return;
    }
    if(!"ORGANIZER".equalsIgnoreCase(currentUser.getRole())) {
        response.sendRedirect("bookings");
        return;
    }
%>
<html>
<head>
    <title>Events - Event Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(180deg, #f4f7fb 0%, #edf2f7 100%);
        }

        .section-card {
            border: 0;
            border-radius: 20px;
            box-shadow: 0 18px 40px rgba(15, 23, 42, 0.08);
            overflow: hidden;
            background: #fff;
        }

        .section-card .card-header {
            padding: 1.1rem 1.4rem;
            border: 0;
        }

        .section-card .card-header h5 {
            margin-bottom: 0.2rem;
        }

        .section-card .card-header small {
            display: block;
            opacity: 0.92;
        }

        .event-tile {
            border: 0;
            border-radius: 18px;
            box-shadow: 0 14px 32px rgba(15, 23, 42, 0.08);
            height: 100%;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .event-tile:hover {
            transform: translateY(-4px);
            box-shadow: 0 18px 36px rgba(15, 23, 42, 0.14);
        }

        .event-tile.mine .card-header {
            background: linear-gradient(135deg, #0d6efd 0%, #198754 100%);
        }

        .event-tile.shared .card-header {
            background: linear-gradient(135deg, #475569 0%, #0f172a 100%);
        }

        .event-tile .card-header {
            color: #fff;
            border: 0;
        }

        .meta-line {
            color: #475569;
            font-size: 0.95rem;
        }

        .event-description {
            color: #334155;
            min-height: 72px;
        }

        @media (max-width: 576px) {
            .section-card .card-header {
                padding: 1rem;
            }
        }
    </style>
</head>
<body>
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2>Welcome, <%= currentUser.getUsername() %>!</h2>
            <p class="text-muted mb-0">Organizer panel for creating and managing events.</p>
        </div>
        <div class="d-flex gap-2">
            <a href="bookings" class="btn btn-outline-primary">View Bookings</a>
            <a href="logout" class="btn btn-danger">Logout</a>
        </div>
    </div>

    <%
        List<Event> events = (List<Event>) request.getAttribute("events");
        boolean hasEvents = events != null && !events.isEmpty();
    %>

    <div class="section-card mb-4">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <div>
                <h5 class="mb-0">My Events</h5>
                <small>Events you created and can fully manage.</small>
            </div>
            <a href="add-event.jsp" class="btn btn-light btn-sm">+ Add New Event</a>
        </div>
        <div class="card-body p-4">
            <div class="row g-4">
                <%
                    boolean hasMyEvents = false;
                    if(hasEvents) {
                        for(Event e : events) {
                            if(currentUser.getUsername().equals(e.getOrganizer())) {
                                hasMyEvents = true;
                %>
                <div class="col-lg-6">
                    <div class="card event-tile mine">
                        <div class="card-header d-flex justify-content-between align-items-start">
                            <div>
                                <h5 class="mb-1"><%= e.getTitle() %></h5>
                                <small>Event ID: <%= e.getId() %></small>
                            </div>
                            <span class="badge bg-light text-dark">Owner</span>
                        </div>
                        <div class="card-body p-4">
                            <div class="meta-line mb-2"><strong>Date:</strong> <%= e.getDate() %></div>
                            <div class="meta-line mb-2"><strong>Location:</strong> <%= e.getLocation() %></div>
                            <div class="meta-line mb-3"><strong>Organizer:</strong> <%= e.getOrganizer() %></div>
                            <p class="event-description mb-4"><%= e.getDescription() %></p>
                            <div class="d-flex gap-2">
                                <a href="edit-event.jsp?id=<%= e.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                                <a href="deleteEvent?id=<%= e.getId() %>"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Delete this event?')">Delete</a>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                            }
                        }
                    }
                    if(!hasMyEvents) {
                %>
                <div class="col-12">
                    <div class="alert alert-secondary mb-0">You have not created any events yet.</div>
                </div>
                <% } %>
            </div>
        </div>
    </div>

    <div class="section-card">
        <div class="card-header bg-dark text-white">
            <h5 class="mb-0">All Events</h5>
            <small>Everything visible in the system. Only your events can be edited or deleted.</small>
        </div>
        <div class="card-body p-4">
            <div class="row g-4">
                <%
                    if(hasEvents) {
                        for(Event e : events) {
                            boolean isOwner = currentUser.getUsername().equals(e.getOrganizer());
                %>
                <div class="col-lg-6">
                    <div class="card event-tile <%= isOwner ? "mine" : "shared" %>">
                        <div class="card-header d-flex justify-content-between align-items-start">
                            <div>
                                <h5 class="mb-1"><%= e.getTitle() %></h5>
                                <small>Event ID: <%= e.getId() %></small>
                            </div>
                            <span class="badge <%= isOwner ? "bg-light text-dark" : "bg-secondary" %>">
                                <%= isOwner ? "My Event" : "View Only" %>
                            </span>
                        </div>
                        <div class="card-body p-4">
                            <div class="meta-line mb-2"><strong>Date:</strong> <%= e.getDate() %></div>
                            <div class="meta-line mb-2"><strong>Location:</strong> <%= e.getLocation() %></div>
                            <div class="meta-line mb-3"><strong>Organizer:</strong> <%= e.getOrganizer() %></div>
                            <p class="event-description mb-4"><%= e.getDescription() %></p>
                            <div class="d-flex gap-2">
                                <% if(isOwner) { %>
                                <a href="edit-event.jsp?id=<%= e.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                                <a href="deleteEvent?id=<%= e.getId() %>"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Delete this event?')">Delete</a>
                                <% } else { %>
                                <span class="text-muted small align-self-center">Created by another organizer</span>
                                <% } %>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                <div class="col-12">
                    <div class="alert alert-secondary mb-0">No events found. Add some!</div>
                </div>
                <% } %>
            </div>
        </div>
    </div>
</div>
</body>
</html>
