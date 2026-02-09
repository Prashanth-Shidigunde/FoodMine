// File: com.tap.servlets.OrderSuccessServlet.java
package com.tap.servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/orderSuccess")
public class OrderSuccessServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        // Get order ID from URL parameter
        String orderId = req.getParameter("orderId");
        
        // Optional: Validate order ID (e.g., check if exists in DB)
        if (orderId == null || orderId.trim().isEmpty()) {
            resp.sendRedirect("HomeServlet");
            return;
        }
        
        // Forward to JSP (JSP must be in WEB-INF to prevent direct access)
        RequestDispatcher rd = req.getRequestDispatcher("orderSuccess.jsp");
        rd.forward(req, resp);
    }
}