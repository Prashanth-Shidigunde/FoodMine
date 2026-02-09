// com.tap.servlets.CheckoutServlet.java
package com.tap.servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        
        // Validate cart exists
        if (session == null || session.getAttribute("cart") == null) {
            resp.sendRedirect("HomeServlet");
            return;
        }
        
        // Forward to checkout JSP (or process order)
        RequestDispatcher rd = req.getRequestDispatcher("checkout.jsp");
        rd.forward(req, resp);
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        // Handle direct GET access (optional)
        doPost(req, resp);
    }
}