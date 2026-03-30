package dao;

import model.Booking;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {
    private final File file;

    public BookingDAO(String basePath) {
        File dataDirectory = new File(basePath);
        if (!dataDirectory.exists()) {
            dataDirectory.mkdirs();
        }
        this.file = new File(dataDirectory, "bookings.txt");
    }

    public void addBooking(Booking booking) throws IOException {
        booking.setId(getNextId());

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            writer.write(booking.toString());
            writer.newLine();
        }
    }

    public List<Booking> getBookingsByUsername(String username) throws IOException {
        List<Booking> allBookings = getAllBookings();
        List<Booking> userBookings = new ArrayList<>();

        for (Booking booking : allBookings) {
            if (booking.getUsername().equals(username)) {
                userBookings.add(booking);
            }
        }

        return userBookings;
    }

    public List<Booking> getAllBookings() throws IOException {
        List<Booking> bookings = new ArrayList<>();
        if (!file.exists()) {
            return bookings;
        }

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (line.trim().isEmpty()) {
                    continue;
                }

                String[] parts = line.split(":", 6);
                if (parts.length == 6) {
                    try {
                        bookings.add(new Booking(
                                Integer.parseInt(parts[0]),
                                Integer.parseInt(parts[1]),
                                parts[2],
                                parts[3],
                                Integer.parseInt(parts[4]),
                                parts[5]
                        ));
                    } catch (Exception ex) {
                        // Skip corrupted line
                    }
                }
            }
        }

        return bookings;
    }

    public Booking getBookingById(int id) throws IOException {
        for (Booking booking : getAllBookings()) {
            if (booking.getId() == id) {
                return booking;
            }
        }
        return null;
    }

    public void updateBooking(Booking updatedBooking) throws IOException {
        List<Booking> bookings = getAllBookings();

        for (int i = 0; i < bookings.size(); i++) {
            if (bookings.get(i).getId() == updatedBooking.getId()) {
                bookings.set(i, updatedBooking);
                break;
            }
        }

        rewriteFile(bookings);
    }

    public void deleteBooking(int id) throws IOException {
        List<Booking> bookings = getAllBookings();
        bookings.removeIf(booking -> booking.getId() == id);
        rewriteFile(bookings);
    }

    private int getNextId() throws IOException {
        List<Booking> bookings = getAllBookings();
        return bookings.isEmpty() ? 1 : bookings.get(bookings.size() - 1).getId() + 1;
    }

    private void rewriteFile(List<Booking> bookings) throws IOException {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            for (Booking booking : bookings) {
                writer.write(booking.toString());
                writer.newLine();
            }
        }
    }
}
