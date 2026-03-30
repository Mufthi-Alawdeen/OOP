# Event Management System CRUD

Java web application for:
- user registration and login
- admin user management CRUD
- organizer event CRUD
- ticket booking CRUD

## Features

### Admin
- Login as admin
- Create users
- Search users
- Update users
- Delete users

### Organizer
- Create events
- View all events
- Edit only events created by that organizer
- Delete only events created by that organizer

### Booker
- View available events
- Book tickets
- Update bookings
- Delete bookings

## Default Admin Login

- Username: `admin`
- Password: `admin123`

## Requirements

- Java JDK 8 or later
- Maven
- Apache Tomcat 9

## Project Structure

- `src/main/java` - Java source files
- `src/main/webapp` - JSP files and web resources
- `src/main/webapp/data` - text-based storage files
- `pom.xml` - Maven configuration

## How To Run

### 1. Clone or extract the project

Place the project in any folder on your machine.

### 2. Build the project

Open a terminal in the project folder and run:

```powershell
mvn clean package
```

### 3. Deploy to Tomcat

After building, Maven creates:

```text
target/EventManagementSystemCRUD.war
```

Copy that WAR file into Tomcat's `webapps` folder.

### 4. Start Tomcat

Start the Tomcat server.

### 5. Open the application

Open this URL in your browser:

```text
http://localhost:8080/EventManagementSystemCRUD/
```

## Running In IntelliJ IDEA

1. Open the project.
2. Let IntelliJ import the Maven project.
3. Configure Tomcat as an application server.
4. Deploy the artifact.
5. Run the project.

## Files To Share

Include:
- `src/`
- `pom.xml`
- `README.md`
- `.gitignore`

Do not include:
- `target/`
- `.idea/`
- `*.iml`

## Suggested .gitignore

```gitignore
target/
.idea/
*.iml
```

## Notes

- User, event, and booking data are stored in text files under `src/main/webapp/data`.
- Admin accounts cannot be created through public registration.
- Only the organizer who created an event can edit or delete it.
