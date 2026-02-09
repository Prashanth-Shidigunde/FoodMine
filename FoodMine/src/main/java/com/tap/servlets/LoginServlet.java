// File: src/com/tap/servlets/LoginServlet.java
package com.tap.servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.tap.daoimpl.UserDAOimpl;
import com.tap.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        // Get form inputs
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        // Validate input
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            resp.sendRedirect("login.jsp?error=empty");
            return;
        }

        try {
            UserDAOimpl userDAO = new UserDAOimpl();
            
            // Fetch user by username (you'll need this method — see note below)
            User user = userDAO.getUser(username);
            
            // Validate credentials
            if (user != null && password.equals(user.getPassword())) {
                // ✅ Login successful
                HttpSession session = req.getSession();
                session.setAttribute("username", user.getUsername());
                session.setAttribute("userId", user.getId());
                
                resp.sendRedirect("HomeServlet");
            } else {
                // ❌ Invalid credentials
                resp.sendRedirect("login.jsp?error=invalid");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("login.jsp?error=server");
        }
    }
}