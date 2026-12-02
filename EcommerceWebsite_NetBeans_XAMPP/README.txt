SHOPZONE E-COMMERCE - NETBEANS + XAMPP

REQUIREMENTS
1. JDK 17 or newer
2. Apache NetBeans
3. Apache Tomcat 10.1+
4. XAMPP (MySQL)
5. Internet connection once for Maven dependencies

DATABASE
1. Start MySQL in XAMPP.
2. Open http://localhost/phpmyadmin
3. Click Import.
4. Select database/ecommerce.sql.
5. Click Go.
Default XAMPP credentials used by this project:
Username: root
Password: empty
If your MySQL password is different, edit:
src/main/java/com/ecommerce/util/DBConnection.java

NETBEANS
1. File > Open Project and select this folder.
2. Wait for Maven dependencies to download.
3. Register Apache Tomcat 10.1+ in Tools > Servers.
4. Right-click the project > Run.
5. Open http://localhost:8080/EcommerceWebsite/

FEATURES
- Modern responsive home page
- MySQL product database
- Product listing
- Registration
- Login/logout
- Session
- Browser-based shopping cart
- Demo checkout
- Database tables ready for orders/admin expansion

IMPORTANT
This is an educational starter project. Passwords are currently stored as plain text for simplicity.
Before real deployment, replace this with BCrypt/Argon2 password hashing, server-side cart/order handling,
CSRF protection, validation, secure sessions, HTTPS, and a real payment gateway.

TOMCAT NOTE
This project uses jakarta.servlet (Tomcat 10+). Do not use Tomcat 9 with this exact code.
