package com.ecommerce.controller;

import com.ecommerce.util.DBConnection;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String email=req.getParameter("email"), password=req.getParameter("password");
        String sql="SELECT id,name,role FROM users WHERE email=? AND password=?";
        try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement(sql)) {
            p.setString(1,email); p.setString(2,password);
            try(ResultSet r=p.executeQuery()) {
                if(r.next()) {
                    HttpSession s=req.getSession();
                    s.setAttribute("userId",r.getInt("id"));
                    s.setAttribute("userName",r.getString("name"));
                    s.setAttribute("role",r.getString("role"));
                    resp.sendRedirect("index.jsp");
                } else resp.sendRedirect("login.jsp?error=Invalid+email+or+password");
            }
        } catch(Exception e) { e.printStackTrace(); resp.sendRedirect("login.jsp?error=Database+error"); }
    }
}
