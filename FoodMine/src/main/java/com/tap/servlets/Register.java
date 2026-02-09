// File: src/com/tap/servlets/RegisterServlet.java
package com.tap.servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.tap.daoimpl.UserDAOimpl;
import com.tap.model.User;

@WebServlet("/register")
public class Register extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        // Get form parameters
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        // Basic validation (you can enhance this)
        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            username == null || username.trim().isEmpty() ||
            password == null || password.length() < 6) {
            resp.sendRedirect("register.jsp?error=invalid");
            return;
        }

        UserDAOimpl userDAO = new UserDAOimpl();

        // Check if email already exists
        if (userDAO.emailExists(email)) {
            resp.sendRedirect("register.jsp?error=email");
            return;
        }

        // Optional: Check if username already exists (add method in DAO if needed)
        // if (userDAO.usernameExists(username)) { ... }

        try {
            // Create new user (role = "USER" by default)
            User newUser = new User(name, username, password, email, phone, address, "USER");
            userDAO.adduser(newUser);

            // Auto-login: store in session
            HttpSession session = req.getSession();
            session.setAttribute("username", username);
            
            // Optional: fetch generated user ID and store it
            // You can add getUserByUsername() to your DAO to get full user object
            // For now, we assume login by username is enough

            // Redirect to home after successful registration
            resp.sendRedirect("HomeServlet");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("register.jsp?error=server");
        }
    }
}