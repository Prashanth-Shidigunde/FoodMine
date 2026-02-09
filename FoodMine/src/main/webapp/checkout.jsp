<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Cart" %>
<%
    Cart cart = (Cart) session.getAttribute("cart");
    if (cart == null || cart.getItems().isEmpty()) {
        response.sendRedirect("HomeServlet");
        return;
    }
    double total = cart.getTotalPrice();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout - FoodMate</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 800px; margin: 0 auto; display: flex; gap: 30px; }
        .order-summary, .payment-section { background: white; padding: 25px; border-radius: 16px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        .order-summary { flex: 1; }
        .payment-section { flex: 2; }
        h2 { margin-bottom: 20px; color: #333; }
        .item { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #eee; }
        .total { font-size: 18px; font-weight: bold; margin-top: 15px; color: #e74c3c; }
        
        .payment-method { margin: 20px 0; }
        .method-option { 
            display: flex; align-items: center; margin: 12px 0; 
            padding: 15px; border: 2px solid #ddd; border-radius: 12px; cursor: pointer;
            transition: all 0.3s;
        }
        .method-option:hover { border-color: #ff6f61; }
        .method-option input[type="radio"] { margin-right: 15px; width: 18px; height: 18px; }
        .method-label { font-weight: 600; font-size: 16px; }
        .method-desc { color: #666; margin-top: 5px; font-size: 14px; }
        
        .btn { 
            background: #ff6f61; color: white; border: none; padding: 14px 25px; 
            font-size: 16px; border-radius: 10px; cursor: pointer; width: 100%;
            margin-top: 20px; font-weight: bold; transition: background 0.3s;
        }
        .btn:hover { background: #e65b50; }
        .back-link { display: inline-block; margin-top: 15px; color: #ff6f61; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <!-- Order Summary -->
        <div class="order-summary">
            <h2>Order Summary</h2>
            <%
                for (var item : cart.getItems().values()) {
            %>
                <div class="item">
                    <span><%= item.getName() %> × <%= item.getQuantity() %></span>
                    <span>₹<%= item.getTotalPrice() %></span>
                </div>
            <%
                }
            %>
            <div class="total">Total: ₹<%= total %></div>
            <a href="cart.jsp" class="back-link">← Back to Cart</a>
        </div>

        <!-- Payment Section -->
        <div class="payment-section">
            <h2>Payment Method</h2>
            <form action="placeOrder" method="post">
                <div class="payment-method">
                    <label class="method-option">
                        <input type="radio" name="paymentMethod" value="UPI" required>
                        <div>
                            <div class="method-label">📱 UPI Payment</div>
                            <div class="method-desc">Pay via Google Pay, PhonePe, Paytm, etc.</div>
                        </div>
                    </label>
                    
                    <label class="method-option">
                        <input type="radio" name="paymentMethod" value="CARD">
                        <div>
                            <div class="method-label">💳 Credit/Debit Card</div>
                            <div class="method-desc">Visa, Mastercard, Rupay</div>
                        </div>
                    </label>
                    
                    <label class="method-option">
                        <input type="radio" name="paymentMethod" value="COD">
                        <div>
                            <div class="method-label">💰 Cash on Delivery</div>
                            <div class="method-desc">Pay when your order arrives</div>
                        </div>
                    </label>
                </div>
                
                <button type="submit" class="btn">Confirm & Place Order</button>
            </form>
        </div>
    </div>
</body>
</html>