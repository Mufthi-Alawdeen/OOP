package servlet;

import dao.EventDAO;
import model.Event;
import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/updateEvent")
public class UpdateEventServlet extends HttpServlet {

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

        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String date = request.getParameter("date");
        String location = request.getParameter("location");
        String description = request.getParameter("description");
        EventDAO eventDAO = new EventDAO(getServletContext().getRealPath("/data"));
        Event existingEvent = null;
        for (Event event : eventDAO.getAllEvents()) {
            if (event.getId() == id) {
                existingEvent = event;
                break;
            }
        }

        if (existingEvent == null || !currentUser.getUsername().equals(existingEvent.getOrganizer())) {
            response.sendRedirect("events");
            return;
        }

        Event updatedEvent = new Event(id, title, date, location, description, existingEvent.getOrganizer());
        eventDAO.updateEvent(updatedEvent);

        response.sendRedirect("events");
    }
}
