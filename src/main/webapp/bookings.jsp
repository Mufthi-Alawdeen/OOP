<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Booking" %>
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
    boolean organizer = "ORGANIZER".equalsIgnoreCase(currentUser.getRole());
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
    List<Event> events = (List<Event>) request.getAttribute("events");
%>
<html>
<head>
    <title>Bookings - Event Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(180deg, #f4f8fb 0%, #eef3f8 100%);
        }

        .event-card {
            border: 0;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 18px 40px rgba(32, 52, 89, 0.10);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            height: 100%;
        }

        .event-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 22px 44px rgba(32, 52, 89, 0.16);
        }

        .event-banner {
            background: linear-gradient(135deg, #0d6efd 0%, #20c997 100%);
            color: #fff;
            padding: 1rem 1.25rem;
        }

        .event-meta {
            font-size: 0.92rem;
            color: #5c6b7a;
        }

        .event-description {
            min-height: 72px;
            color: #334155;
        }

        .booking-table-card {
            border: 0;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 18px 40px rgba(32, 52, 89, 0.10);
        }
    </style>
</head>
<body class="bg-light">
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2><%= organizer ? "Booking Overview" : "My Ticket Bookings" %></h2>
            <p class="text-muted mb-0">
                <%= organizer ? "See every ticket reservation across events." : "Choose an event and manage your ticket reservations." %>
            </p>
        </div>
        <div class="d-flex gap-2">
            <% if(organizer) { %>
            <a href="events" class="btn btn-outline-primary">Manage Events</a>
            <% } %>
            <a href="logout" class="btn btn-danger">Logout</a>
        </div>
    </div>

    <% if(!organizer) { %>
    <div class="mb-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <div>
                <h4 class="mb-1">Available Events</h4>
                <p class="text-muted mb-0">Browse the event details and book tickets directly from each card.</p>
            </div>
        </div>

        <div class="row g-4">
            <%
                if(events != null && !events.isEmpty()) {
                    for(Event event : events) {
            %>
            <div class="col-lg-6">
                <div class="card event-card">
                    <div class="event-banner">
                        <div class="d-flex justify-content-between align-items-start">
                            <div>
                                <h5 class="mb-1"><%= event.getTitle() %></h5>
                                <div class="small opacity-75">Event ID: <%= event.getId() %></div>
                            </div>
                            <span class="badge bg-light text-dark">Open</span>
                        </div>
                    </div>
                    <div class="card-body p-4">
                        <div class="event-meta mb-3">
                            <div><strong>Date:</strong> <%= event.getDate() %></div>
                            <div><strong>Location:</strong> <%= event.getLocation() %></div>
                            <div><strong>Organizer:</strong> <%= event.getOrganizer() %></div>
                        </div>
                        <p class="event-description mb-4"><%= event.getDescription() %></p>

                        <form action="addBooking" method="post" class="row g-2 align-items-end">
                            <input type="hidden" name="eventId" value="<%= event.getId() %>">
                            <div class="col-sm-4">
                                <label class="form-label mb-1">Tickets</label>
                                <input type="number" name="ticketCount" class="form-control" min="1" value="1" required>
                            </div>
                            <div class="col-sm-8">
                                <button type="submit" class="btn btn-success w-100">Book This Event</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <div class="col-12">
                <div class="alert alert-secondary mb-0">No events are available for booking yet.</div>
            </div>
            <% } %>
        </div>
    </div>
    <% } %>

    <div class="card booking-table-card">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0"><%= organizer ? "All Bookings" : "Your Bookings" %></h5>
        </div>
        <div class="card-body">
            <table class="table table-striped align-middle">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Event ID</th>
                    <th>Event</th>
                    <th>User</th>
                    <th>Tickets</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <%
                    if(bookings != null && !bookings.isEmpty()) {
                        for(Booking booking : bookings) {
                %>
                <tr>
                    <td><%= booking.getId() %></td>
                    <td><%= booking.getEventId() %></td>
                    <td><%= booking.getEventTitle() %></td>
                    <td><%= booking.getUsername() %></td>
                    <td><%= booking.getTicketCount() %></td>
                    <td><%= booking.getStatus() %></td>
                    <td>
                        <a href="edit-booking.jsp?id=<%= booking.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                        <a href="deleteBooking?id=<%= booking.getId() %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Delete this booking?')">Delete</a>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="7" class="text-center">No bookings found.</td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
