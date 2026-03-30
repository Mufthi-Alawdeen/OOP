package model;

public class Booking {
    private int id;
    private int eventId;
    private String eventTitle;
    private String username;
    private int ticketCount;
    private String status;

    public Booking() {}

    public Booking(int id, int eventId, String eventTitle, String username, int ticketCount, String status) {
        this.id = id;
        this.eventId = eventId;
        this.eventTitle = eventTitle;
        this.username = username;
        this.ticketCount = ticketCount;
        this.status = status;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getEventId() { return eventId; }
    public void setEventId(int eventId) { this.eventId = eventId; }

    public String getEventTitle() { return eventTitle; }
    public void setEventTitle(String eventTitle) { this.eventTitle = eventTitle; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public int getTicketCount() { return ticketCount; }
    public void setTicketCount(int ticketCount) { this.ticketCount = ticketCount; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    @Override
    public String toString() {
        return id + ":" + eventId + ":" + eventTitle + ":" + username + ":" + ticketCount + ":" + status;
    }
}
