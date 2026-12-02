package com.ecommerce.controller;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Collections;
import java.util.List;

public class ProductServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<Product> products = new ProductDAO().getAllProducts();
            getServletContext().log("ProductServlet loaded " + products.size() + " active products");
            req.setAttribute("products", products);
        } catch (Exception e) {
            getServletContext().log("ProductServlet could not load products", e);
            req.setAttribute("products", Collections.emptyList());
            req.setAttribute("productError", "Database error: " + e.getClass().getSimpleName() + ": " + e.getMessage() + " (see Tomcat Output for details).");
        }
        req.getRequestDispatcher("/products.jsp").forward(req, resp);
    }
}