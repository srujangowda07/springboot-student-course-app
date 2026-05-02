# Student Course Management System

This is a Spring Boot web application that manages students and their assigned courses. The application demonstrates basic CRUD operations (Create, Read, Update) along with entity relationships using Spring Data JPA.

---

## Overview

The system consists of two main entities:

* Student
* Course

Each student is associated with one course (Many-to-One relationship), and each course can have multiple students (One-to-Many relationship).

The application follows a layered architecture:

Controller → Service → Repository → Database

---

## Features

* Add new students
* View list of all students
* Update existing student details
* Assign students to courses
* Display student data along with course information (JOIN query)

---

## Technologies Used

* Java 17
* Spring Boot
* Spring Data JPA (Hibernate)
* MySQL
* JSP (JSTL)
* Maven

---

## Project Structure

```
src/main/java/com/srujan/studentcourse/
    controller/
    service/
    repository/
    entity/

src/main/resources/
    application.properties
    data.sql (optional)

src/main/webapp/WEB-INF/views/
    add-student.jsp
    list-students.jsp
    update-student.jsp
```

---

## Database Setup

1. Install MySQL
2. Create a database:

```
CREATE DATABASE studentdb;
```

---

## Configuration

Update database credentials in application.properties:

```
spring.datasource.url=jdbc:mysql://localhost:3306/studentdb
spring.datasource.username=root
spring.datasource.password=YOUR_DB_PASSWORD
```

---

## Running the Application

Using IntelliJ IDEA:

* Open the project
* Run StudentCourseAppApplication

Using command line:

```
mvn spring-boot:run
```

---

## Accessing the Application

```
http://localhost:8080/students
```

---

## Testing

A unit test is included for the service layer using JUnit and Mockito.

---

## Notes

* The application uses JSP for the view layer
* Database tables are created automatically using JPA
* Ensure MySQL server is running before starting the application
* Replace placeholder password with your local database password


