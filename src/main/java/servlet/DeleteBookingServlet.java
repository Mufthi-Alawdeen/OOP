package servlet;

import dao.BookingDAO;
import model.Booking;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/deleteBooking")
public class DeleteBookingServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));
        User currentUser = (User) session.getAttribute("currentUser");
        if ("ADMIN".equalsIgnoreCase(currentUser.getRole())) {
            response.sendRedirect("users");
            return;
        }
        BookingDAO bookingDAO = new BookingDAO(getServletContext().getRealPath("/data"));
        Booking booking = bookingDAO.getBookingById(id);

        if (booking == null) {
            response.sendRedirect("bookings");
            return;
        }

        if (!"ORGANIZER".equalsIgnoreCase(currentUser.getRole()) &&
                !currentUser.getUsername().equals(booking.getUsername())) {
            response.sendRedirect("bookings");
            return;
        }

        bookingDAO.deleteBooking(id);
        response.sendRedirect("bookings");
    }
}
