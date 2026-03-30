package servlet;

import dao.BookingDAO;
import model.Booking;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/updateBooking")
public class UpdateBookingServlet extends HttpServlet {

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
        int id = Integer.parseInt(request.getParameter("id"));
        int eventId = Integer.parseInt(request.getParameter("eventId"));
        String eventTitle = request.getParameter("eventTitle");
        String username = request.getParameter("username");
        int ticketCount = Integer.parseInt(request.getParameter("ticketCount"));
        String status = request.getParameter("status");

        if (!"ORGANIZER".equalsIgnoreCase(currentUser.getRole()) &&
                !currentUser.getUsername().equals(username)) {
            response.sendRedirect("bookings");
            return;
        }

        BookingDAO bookingDAO = new BookingDAO(getServletContext().getRealPath("/data"));
        bookingDAO.updateBooking(new Booking(id, eventId, eventTitle, username, ticketCount, status));

        response.sendRedirect("bookings");
    }
}
