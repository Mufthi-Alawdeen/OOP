package model;

public class Event {
    private int id;
    private String title;
    private String date;
    private String location;
    private String description;
    private String organizer;

    public Event() {}

    public Event(int id, String title, String date, String location, String description, String organizer) {
        this.id = id;
        this.title = title;
        this.date = date;
        this.location = location;
        this.description = description;
        this.organizer = organizer;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getOrganizer() { return organizer; }
    public void setOrganizer(String organizer) { this.organizer = organizer; }

    @Override
    public String toString() {
        return id + ":" + title + ":" + date + ":" + location + ":" + description + ":" + organizer;
    }
}