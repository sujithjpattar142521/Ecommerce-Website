# ShopZone E-Commerce Website

## Project Description

ShopZone is an educational online shopping application built with Java. It demonstrates a basic e-commerce flow: visitors can browse products, register or log in, add items to a browser-based cart, and try a sample checkout.

The application reads product and account data from MySQL. Jakarta Servlets handle requests and JDBC database access, while JSP pages render the web interface. The shopping cart is stored in the browser, and checkout is a demonstration only.

## Technologies Used

- Java 17
- HTML5
- CSS3
- Jakarta Servlets 6.0
- JSP
- JDBC
- MySQL
- MySQL Connector/J 9.4.0
- Maven
- Apache Tomcat 10.1 or newer
- Apache NetBeans IDE
- XAMPP MySQL

## Features

- Responsive home page and product catalog
- Product data loaded from MySQL
- User registration
- Login and logout with HTTP session handling
- Browser-based shopping cart using local storage
- Demo checkout flow
- Starter product data included in the database setup script

## Project Architecture

The application uses a servlet-based web architecture:

- **Controller** — Java Servlets handle product, registration, login, and logout requests
- **DAO** — Product data access code communicates with the database
- **Model** — Java classes represent application data such as products
- **JSP views** — Render the home page, catalog, login, registration, and cart
- **Database utility** — JDBC connection helper connects the application to MySQL

## Database Details

- Database name: ecommerce
- Database: MySQL
- Main setup file: database/ecommerce.sql
- Optional product insert script: database/add_products.sql
- Tables: users, products, orders, and order_items

## Installation and Execution

1. Install Java 17 or newer.
2. Install Apache NetBeans and Apache Tomcat 10.1 or newer.
3. Install XAMPP and start MySQL.
4. Open http://localhost/phpmyadmin and import database/ecommerce.sql.
5. Check the MySQL connection settings in src/main/java/com/ecommerce/util/DBConnection.java. The current project settings use database ecommerce, port 3307, username root, and an empty password. Adjust these values if your MySQL setup differs.
6. Open the project folder in NetBeans and wait for Maven dependencies to load.
7. Register Tomcat in NetBeans if it is not already configured.
8. Build and run the project on Tomcat.
9. Open http://localhost:8080/EcommerceWebsite/ in a browser. If Tomcat uses a different context path, use the URL shown in its deployment output.

## Database Setup

1. Start MySQL in XAMPP.
2. Open http://localhost/phpmyadmin.
3. Select **Import** and choose database/ecommerce.sql from the project folder.
4. Click **Go** to create the ecommerce database and its tables, then add the sample products.
5. If your MySQL server is using port 3306 instead of 3307, update the JDBC URL in DBConnection.java to match.

## Screenshots

Add application screenshots to a screenshots folder and link them here.

## Deployment

The application is configured for deployment on Apache Tomcat 10.1 or newer. Add the public URL here if you deploy it to a hosting service.

## GitHub Repository

Add the GitHub repository URL here after publishing the project.

## Author

SUJITH.J.PATTAR

## Project Notes

This is an educational project. Passwords are currently stored as plain text, the cart is stored in the browser, and checkout only displays a demo message. Do not use it to process real customer accounts or payments without adding appropriate security, server-side order handling, and a payment provider.

