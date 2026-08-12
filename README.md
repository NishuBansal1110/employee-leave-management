# Employee Leave Management System

A premium, glassmorphic full-stack Java web application that allows employees to register, log in, apply for leaves, and track their history, while giving administrators the power to review, search, filter, and approve or reject leave requests in real-time.

---

## Technical Stack

- **Frontend:** HTML5, CSS3, Vanilla JavaScript (featuring custom glassmorphism styling, responsive layouts, and fetch/AJAX dynamic integrations)
- **Backend:** Java (Servlets + JSP) running on Apache Tomcat 9
- **Database:** MySQL 8
- **Build System:** Maven 3 (pre-configured with Embedded Tomcat for quick startup)
- **Session Management:** HttpSession (role-based security mappings)
- **Password Security:** BCrypt (org.mindrot.jbcrypt)

---

## Folder Structure

```text
LeaveManagementSystem/
├── src/main/java/com/lms/
│   ├── controller/         # Servlets: Login, Register, ApplyLeave, LeaveHistory, AdminDashboard, ApproveReject, Logout
│   ├── dao/                # UserDAO and LeaveRequestDAO (JDBC PreparedStatements)
│   ├── model/              # User, LeaveRequest, LeaveType (JavaBeans)
│   ├── util/               # DBConnection, PasswordUtil
│   └── Main.java           # Tomcat Embedded entrypoint bootstrap
├── src/main/webapp/
│   ├── WEB-INF/web.xml     # Deployment descriptor
│   ├── css/style.css       # Core stylesheet with rich animations & color variables
│   ├── js/script.js        # Form validation and dynamic AJAX handlers
│   ├── index.jsp           # Login page
│   ├── register.jsp        # Registration page
│   ├── employee-dashboard.jsp # Employee metrics & stats
│   ├── apply-leave.jsp     # Leave request form
│   ├── leave-history.jsp   # Leave request lists
│   ├── admin-dashboard.jsp # Admin console with filters & action buttons
│   └── error.jsp           # Access restrictions & error displays
├── leave_management.sql    # Database schema & initial seeds
├── pom.xml                 # Maven dependency management
└── README.md               # Setup and running instructions
```

---

## Prerequisites

- **Java Development Kit (JDK):** Version 17 or higher
- **Maven:** Version 3.x
- **Database:** MySQL 8.x
- **Tomcat:** Embedded 9.0.93 (provided automatically via Maven dependencies)

---

## Setup & Running Instructions

### 1. Database Initialization
Ensure your MySQL server is running. Log into MySQL and run the database setup script:
```bash
mysql -u root -p < leave_management.sql
```
*Note: This creates the database `leave_management_db`, defines tables, and seeds initial values.*

### 2. Configure Database Credentials
Open [DBConnection.java](file:///Users/nishubansal/.gemini/antigravity-ide/scratch/LeaveManagementSystem/src/main/java/com/lms/util/DBConnection.java) and modify credentials to match your MySQL environment:
```java
private static final String URL = "jdbc:mysql://localhost:3306/leave_management_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
private static final String USER = "root";
private static final String PASSWORD = "yourpassword";
```

### 3. Run the Application
You can run the application directly from the command line using Maven:
```bash
mvn clean compile exec:java
```
Once you see the message `Tomcat started successfully on port 8080`, the website is live!

- Access the portal at: **`http://localhost:8080/`**

---

## Default Login Credentials

For testing purposes, the database is pre-seeded with the following users:

### Administrator
- **Email:** `admin@lms.com`
- **Password:** `admin123`

### Employees
- **Email:** `jane@lms.com`
- **Password:** `emp123`
- **Email:** `john@lms.com`
- **Password:** `emp123`

You can also self-register a new employee user using the **Register here** link on the login page.
