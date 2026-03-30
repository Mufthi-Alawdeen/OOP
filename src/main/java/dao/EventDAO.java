package dao;

import model.Event;
import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class EventDAO {
    private final File file;

    public EventDAO(String basePath) {
        File dataDirectory = new File(basePath);
        if (!dataDirectory.exists()) {
            dataDirectory.mkdirs();
        }
        this.file = new File(dataDirectory, "events.txt");
    }

    // CREATE
    public void addEvent(Event event) throws IOException {
        int newId = getNextId();
        event.setId(newId);

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            writer.write(event.toString());
            writer.newLine();
        }
    }

    // READ - Get all events
    public List<Event> getAllEvents() throws IOException {
        List<Event> events = new ArrayList<>();
        if (!file.exists()) {
            return events;
        }

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (line.trim().isEmpty()) continue;

                String[] parts = line.split(":", 6);
                if (parts.length == 6) {
                    try {
                        Event e = new Event(
                                Integer.parseInt(parts[0]),
                                parts[1],
                                parts[2],
                                parts[3],
                                parts[4],
                                parts[5]
                        );
                        events.add(e);
                    } catch (Exception ex) {
                        // Skip corrupted line
                    }
                }
            }
        }
        return events;
    }

    // UPDATE
    public void updateEvent(Event updatedEvent) throws IOException {
        List<Event> events = getAllEvents();
        for (int i = 0; i < events.size(); i++) {
            if (events.get(i).getId() == updatedEvent.getId()) {
                events.set(i, updatedEvent);
                break;
            }
        }
        rewriteFile(events);
    }

    // DELETE
    public void deleteEvent(int id) throws IOException {
        List<Event> events = getAllEvents();
        events.removeIf(e -> e.getId() == id);
        rewriteFile(events);
    }

    private int getNextId() throws IOException {
        List<Event> events = getAllEvents();
        return events.isEmpty() ? 1 : events.get(events.size() - 1).getId() + 1;
    }

    private void rewriteFile(List<Event> events) throws IOException {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            for (Event e : events) {
                writer.write(e.toString());
                writer.newLine();
            }
        }
    }
}
