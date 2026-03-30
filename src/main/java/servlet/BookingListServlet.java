package servlet;

import dao.BookingDAO;
import dao.EventDAO;
import model.Event;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/bookings")
public class BookingListServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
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
        BookingDAO bookingDAO = new BookingDAO(getServletContext().getRealPath("/data"));
        EventDAO eventDAO = new EventDAO(getServletContext().getRealPath("/data"));

        List<Event> events = eventDAO.getAllEvents();
        request.setAttribute("events", events);

        if ("ORGANIZER".equalsIgnoreCase(currentUser.getRole())) {
            request.setAttribute("bookings", bookingDAO.getAllBookings());
        } else {
            request.setAttribute("bookings", bookingDAO.getBookingsByUsername(currentUser.getUsername()));
        }

        request.getRequestDispatcher("bookings.jsp").forward(request, response);
    }
}
