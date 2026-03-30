<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.BookingDAO" %>
<%@ page import="model.Booking" %>
<%@ page import="model.User" %>
<%
    if(session.getAttribute("currentUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    User currentUser = (User) session.getAttribute("currentUser");
    String idParam = request.getParameter("id");
    Booking booking = null;

    if(idParam != null) {
        try {
            int id = Integer.parseInt(idParam);
            BookingDAO dao = new BookingDAO(application.getRealPath("/data"));
            booking = dao.getBookingById(id);
        } catch(Exception ex) {
            booking = null;
        }
    }

    if(booking == null) {
        response.sendRedirect("bookings");
        return;
    }

    if(!"ORGANIZER".equalsIgnoreCase(currentUser.getRole()) &&
            !currentUser.getUsername().equals(booking.getUsername())) {
        response.sendRedirect("bookings");
        return;
    }
%>
<html>
<head>
    <title>Edit Booking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-warning text-dark">
                    <h4>Edit Booking</h4>
                </div>
                <div class="card-body">
                    <form action="updateBooking" method="post">
                        <input type="hidden" name="id" value="<%= booking.getId() %>">
                        <input type="hidden" name="eventId" value="<%= booking.getEventId() %>">
                        <input type="hidden" name="eventTitle" value="<%= booking.getEventTitle() %>">
                        <input type="hidden" name="username" value="<%= booking.getUsername() %>">

                        <div class="mb-3">
                            <label class="form-label">Event</label>
                            <input type="text" class="form-control" value="<%= booking.getEventTitle() %>" disabled>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Booked By</label>
                            <input type="text" class="form-control" value="<%= booking.getUsername() %>" disabled>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Tickets</label>
                            <input type="number" name="ticketCount" class="form-control" min="1" value="<%= booking.getTicketCount() %>" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-select" required>
                                <option value="BOOKED" <%= "BOOKED".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Booked</option>
                                <option value="CONFIRMED" <%= "CONFIRMED".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Confirmed</option>
                                <option value="CANCELLED" <%= "CANCELLED".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Cancelled</option>
                            </select>
                        </div>

                        <div class="d-flex justify-content-end gap-2">
                            <a href="bookings" class="btn btn-secondary">Cancel</a>
                            <button type="submit" class="btn btn-warning">Update Booking</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
