package servlet;

import dao.EventDAO;
import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/deleteEvent")
public class DeleteEventServlet extends HttpServlet {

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
        if (!"ORGANIZER".equalsIgnoreCase(currentUser.getRole())) {
            response.sendRedirect("bookings");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));

        EventDAO eventDAO = new EventDAO(getServletContext().getRealPath("/data"));
        model.Event existingEvent = null;
        for (model.Event event : eventDAO.getAllEvents()) {
            if (event.getId() == id) {
                existingEvent = event;
                break;
            }
        }

        if (existingEvent == null || !currentUser.getUsername().equals(existingEvent.getOrganizer())) {
            response.sendRedirect("events");
            return;
        }

        eventDAO.deleteEvent(id);

        response.sendRedirect("events");
    }
}
