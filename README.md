# 🌾 FarmFresh

FarmFresh is a state-of-the-art agricultural marketplace designed to link farming households directly with retail and bulk food buyers. By eliminating complex middleman logistics, farmers earn higher wages, and buyers receive fresh, farm-picked produce at wholesale rates.

## ✨ Features

- **Dual-Role Access Portal:** Secure authentication and registration for both Farmers and Buyers.
- **Farmer Dashboard:** Allows farmers to manage their farm profile and list organic, fresh produce directly from their orchards/fields.
- **Buyer Dashboard:** A premium marketplace for retail and bulk buyers to browse harvests, add products to their cart, and checkout seamlessly.
- **Responsive UI:** Built with a beautiful, modern aesthetic utilizing Bootstrap 5, CSS3 micro-animations, and Google Fonts (Playfair Display & Inter).
- **Cart & Order Management:** Fully functional shopping cart and order history tracking for buyers.
- **Robust Backend:** Powered by Spring MVC and Spring JDBC for high-performance and lightweight request processing.

## 🛠️ Technology Stack

- **Backend:** Java 11, Spring MVC 5.x, Spring JDBC
- **Frontend:** HTML5, CSS3, JSP (JavaServer Pages), JSTL, Bootstrap 5.3.3
- **Database:** PostgreSQL (v42.7+)
- **Build Tool:** Maven

## 🚀 Getting Started

### Prerequisites
- **Java JDK 11** or higher
- **Maven** 3.x
- **PostgreSQL** (running on port 5433 by default, configurable in `DBConnection.java`)
- **Tomcat 9** (or compatible Servlet container)

### 1. Database Setup
1. Open pgAdmin or `psql` and create a database named `farmfresh`:
   ```sql
   CREATE DATABASE farmfresh;
   ```
2. Execute the initialization script located at `src/main/resources/schema.sql` to create the necessary tables and populate the initial seed data.

### 2. Application Configuration
Ensure your PostgreSQL credentials match the ones configured in `src/main/java/com/farmfresh/util/DBConnection.java`:
```java
private static final String URL = "jdbc:postgresql://localhost:5433/farmfresh";
private static final String USER = "postgres";
private static final String PASSWORD = "root"; // Update with your PG password
```

### 3. Build & Deploy
1. Build the project using Maven:
   ```bash
   mvn clean install
   ```
2. Deploy the generated `FarmFresh.war` (inside the `target/` directory) to your Tomcat `webapps` directory, or run it directly via your IDE's Smart Tomcat/server configuration.
3. Access the application at `http://localhost:8080/FarmFresh` (or your configured context path).


## 📂 Project Structure

```
FarmFresh/
├── src/main/java/com/farmfresh/
│   ├── controller/     # Spring MVC Controllers (Auth, Buyer, Farmer, Home)
│   ├── dao/            # Data Access Objects (DB logic)
│   ├── model/          # POJO / Entity classes
│   └── util/           # Utility classes (DBConnection)
├── src/main/resources/
│   └── schema.sql      # Database initialization script
├── src/main/webapp/
│   ├── WEB-INF/
│   │   ├── views/      # JSP pages (Dashboards, Login, etc.)
│   │   ├── spring-servlet.xml
│   │   └── web.xml
│   └── index.jsp       # Landing page forwarder
└── pom.xml             # Maven dependencies
```

## 📜 License
&copy; 2026 Farm Fresh &bull; Direct farm procurement platform. All rights reserved.
