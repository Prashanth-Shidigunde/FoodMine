// com.tap.servlets.PlaceOrderServlet.java
package com.tap.servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Timestamp;
import com.tap.model.*;
import com.tap.daoimpl.*;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect("HomeServlet");
            return;
        }
        
        // Get cart and restaurant
        Cart cart = (Cart) session.getAttribute("cart");
        Integer restId = (Integer) session.getAttribute("restId");
        Integer userId = (Integer) session.getAttribute("userId"); // Assume user is logged in
        
        if (cart == null || cart.getItems().isEmpty() || restId == null) {
            resp.sendRedirect("cart.jsp");
            return;
        }
        
        // Get payment method
        String paymentMethod = req.getParameter("paymentMethod");
        if (paymentMethod == null || paymentMethod.isEmpty()) {
            resp.sendRedirect("checkout");
            return;
        }
        
        try {
            // 1. Create Order
            OrderDAOImpl orderDao = new OrderDAOImpl();
            Order order = new Order(
                userId != null ? userId : 1, // Default to user ID 1 if not logged in
                restId,
                new Timestamp(System.currentTimeMillis()).toString(),
                cart.getTotalPrice(),
                "PENDING",
                paymentMethod
            );
            orderDao.addOrder(order);
            
            // 2. Get the generated order ID (you'll need to modify your DAO to return it)
            // For now, get the last order (temporary solution)
            int orderId = orderDao.getLastOrderId(); // You'll implement this method
            
            // 3. Add Order Items
            OrderItemDAOImpl orderItemDao = new OrderItemDAOImpl();
            for (CartItem item : cart.getItems().values()) {
                OrderItem orderItem = new OrderItem(
                    orderId,
                    item.getItemId(),
                    item.getQuantity(),
                    item.getTotalPrice()
                );
                orderItemDao.addOrderItem(orderItem);
            }
            
            // 4. Clear cart
            session.removeAttribute("cart");
            session.removeAttribute("restId");
            
            // 5. Redirect to success page
            resp.sendRedirect("orderSuccess?orderId=" + orderId);
            
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("checkout?error=1");
        }
    }
}