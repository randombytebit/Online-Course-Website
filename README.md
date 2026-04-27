<div align="center">

# Online-Course-Website

**A full-stack course management system for streamlined course tracking, material distribution, and teacher-student collaboration.**

[![Java](https://img.shields.io/badge/Java-17+-ED8B00?style=flat-square&logo=openjdk&logoColor=white)](https://www.java.com/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.x-6DB33F?style=flat-square&logo=springboot&logoColor=white)](https://spring.io/projects/spring-boot)
[![Spring Security](https://img.shields.io/badge/Spring%20Security-Enabled-6DB33F?style=flat-square&logo=springsecurity&logoColor=white)](https://spring.io/projects/spring-security)
[![H2 Database](https://img.shields.io/badge/Database-H2-0052CC?style=flat-square)](https://www.h2database.com/)
[![Status](https://img.shields.io/badge/Status-In%20Development-yellow?style=flat-square)]()

[Report Bug](#) · [Request Feature](#)

</div>

---

## Table of Contents

- [About the Project](#about-the-project)
- [Features](#features)
- [Screenshots](#screenshots)
- [Architecture](#architecture)
- [Tech Stack](#tech-stack)
- [Getting Started](#getting-started)
- [Contributors](#contributors)

---

## About the Project

[Project Name] is a full-stack course database management system designed to streamline course tracking and the distribution of learning materials. The platform supports two user roles — **teachers** and **students** — each with tailored access to manage profiles, share course content, and engage through comments.

The backend is built with Java and Spring Boot, backed by an H2 embedded database for efficient in-process data management, while the frontend delivers a clean and accessible UI designed with UIUX principles in mind.

---

## Features

| Category | Feature |
|---|---|
| **Authentication** | Secure login and registration system with role-based access |
| **User Roles** | Separate teacher and student dashboards and permissions |
| **Profile Management** | Users can view and update their personal profiles |
| **Course Management** | Teachers can create and manage courses and associated materials |
| **Material Distribution** | Students can browse and download course materials |
| **Comments** | Users can post and view comments on course content |
| **Data Management** | Efficient data persistence using H2 embedded database |

---

## Screenshots

---

## Architecture

The project follows a standard layered Spring Boot architecture:

```
src/
└── main/
    ├── java/
    │   └── com/example/[projectname]/
    │       ├── controller/        # REST controllers — handles HTTP requests
    │       ├── service/           # Business logic layer
    │       ├── repository/        # Spring Data JPA repositories
    │       ├── model/             # JPA entity classes
    │       ├── dto/               # Data Transfer Objects
    │       ├── config/            # Spring Security and app configuration
    │       └── [Application].java # Entry point
    └── resources/
        ├── static/                # Frontend assets (CSS, JS)
        ├── templates/             # Thymeleaf / HTML templates
        └── application.properties # App and H2 database config
```

**Request Flow:**

```
Client → Controller → Service → Repository → H2 Database
```

---

## Tech Stack

**Backend**

| Technology | Purpose |
|---|---|
| [Java 17+](https://www.java.com/) | Primary programming language |
| [Spring Boot](https://spring.io/projects/spring-boot) | Application framework and REST API |
| [Spring Security](https://spring.io/projects/spring-security) | Authentication and role-based access control |
| [Spring Data JPA](https://spring.io/projects/spring-data-jpa) | ORM and database interaction |
| [H2 Database](https://www.h2database.com/) | Embedded in-memory/file database |

**Frontend**

| Technology | Purpose |
|---|---|
| [Thymeleaf](https://www.thymeleaf.org/) | Server-side HTML templating |
| HTML / CSS / JavaScript | UI structure and interactivity |

**Design**

| Technology | Purpose |
|---|---|
| [Figma](https://www.figma.com/) | UI/UX design and prototyping |

---

## Getting Started

### Prerequisites

- [Java 17+](https://www.java.com/) installed
- [Maven](https://maven.apache.org/) or [Gradle](https://gradle.org/)
- Any IDE with Spring support (e.g. [IntelliJ IDEA](https://www.jetbrains.com/idea/))

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/randombytebit/Online-Course-Website.git
   cd Online-Course-Webstie
   ```

2. **Build the project**

   ```bash
   # Maven
   mvn clean install

   # Gradle
   ./gradlew build
   ```

3. **Run the application**

   ```bash
   # Maven
   mvn spring-boot:run

   # Gradle
   ./gradlew bootRun
   ```

4. **Access the application**

   Open [http://localhost:8080](http://localhost:8080) in your browser.

5. **Access the H2 Console** (for development)

   Open [http://localhost:8080/h2-console](http://localhost:8080/h2-console)

   Default credentials are configured in `src/main/resources/application.properties`.

---

## Contributors

| Name | Role | GitHub |
|---|---|---|
| Leo Wong | Full Stack Developer & UI/UX Designer | [@randombytebit](https://github.com/randombytebit) |

---

<div align="center">

Online-Course-Website · Built with Java and Spring Boot

</div>
