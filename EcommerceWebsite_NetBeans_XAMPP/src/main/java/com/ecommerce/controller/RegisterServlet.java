package com.ecommerce.controller;

import com.ecommerce.util.DBConnection;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name=req.getParameter("name"), email=req.getParameter("email"), password=req.getParameter("password");
        try(Connection c=DBConnection.getConnection();
            PreparedStatement p=c.prepareStatement("INSERT INTO users(name,email,password) VALUES(?,?,?)")) {
            p.setString(1,name); p.setString(2,email); p.setString(3,password); p.executeUpdate();
            resp.sendRedirect("login.jsp?registered=1");
        } catch(SQLException e) {
            resp.sendRedirect("register.jsp?error=Email+already+exists");
        } catch(Exception e) { e.printStackTrace(); resp.sendRedirect("register.jsp?error=Database+error"); }
    }
}
