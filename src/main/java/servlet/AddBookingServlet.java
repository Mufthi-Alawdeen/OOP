package servlet;

import dao.BookingDAO;
import dao.EventDAO;
import model.Booking;
import model.Event;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/addBooking")
public class AddBookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");
        if ("ADMIN".equalsIgnoreCase(currentUser.getRole())) {
            response.sendRedirect("users");
            return;
        }
        if ("ORGANIZER".equalsIgnoreCase(currentUser.getRole())) {
            response.sendRedirect("events");
            return;
        }

        int eventId = Integer.parseInt(request.getParameter("eventId"));
        int ticketCount = Integer.parseInt(request.getParameter("ticketCount"));

        EventDAO eventDAO = new EventDAO(getServletContext().getRealPath("/data"));
        Event event = null;
        for (Event existingEvent : eventDAO.getAllEvents()) {
            if (existingEvent.getId() == eventId) {
                event = existingEvent;
                break;
            }
        }

        if (event == null) {
            response.sendRedirect("bookings");
            return;
        }

        Booking booking = new Booking(0, event.getId(), event.getTitle(), currentUser.getUsername(), ticketCount, "BOOKED");
        BookingDAO bookingDAO = new BookingDAO(getServletContext().getRealPath("/data"));
        bookingDAO.addBooking(booking);

        response.sendRedirect("bookings");
    }
}
