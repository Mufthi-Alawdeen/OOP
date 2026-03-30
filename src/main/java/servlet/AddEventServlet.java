package servlet;

import dao.EventDAO;
import model.Event;
import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/addEvent")
public class AddEventServlet extends HttpServlet {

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
        if (!"ORGANIZER".equalsIgnoreCase(currentUser.getRole())) {
            response.sendRedirect("bookings");
            return;
        }

        String title = request.getParameter("title");
        String date = request.getParameter("date");
        String location = request.getParameter("location");
        String description = request.getParameter("description");
        String organizer = currentUser.getUsername();

        Event event = new Event(0, title, date, location, description, organizer);

        EventDAO eventDAO = new EventDAO(getServletContext().getRealPath("/data"));
        eventDAO.addEvent(event);

        response.sendRedirect("events");
    }
}
