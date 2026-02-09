<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Menu, java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Restaurant Menu • FoodMate</title>
  <link rel="stylesheet" href="menu.css" />
  <style>
    /* === NAVBAR STYLES (copied from Home.jsp) === */
    * {
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    nav {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 12px 40px;
      background: #ffffff;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
      position: sticky;
      top: 0;
      z-index: 1000;
    }

    .logo {
      font-size: 22px;
      font-weight: bold;
      color: #ff5722;
      text-decoration: none;
    }

    .nav-center {
      position: relative;
    }

    .nav-center form {
      display: flex;
    }

    .nav-center input {
      width: 300px;
      padding: 8px 12px;
      border-radius: 20px;
      border: 1px solid #ddd;
      outline: none;
      font-size: 14px;
    }

    .nav-center button {
      margin-left: 8px;
      background: #ff5722;
      color: white;
      border: none;
      border-radius: 50%;
      width: 32px;
      height: 32px;
      cursor: pointer;
    }

    .nav-right a {
      margin: 0 10px;
      text-decoration: none;
      color: #333;
      font-size: 15px;
      transition: 0.3s;
    }

    .nav-right a:hover {
      color: #ff5722;
    }

    .user-info {
      display: flex;
      align-items: center;
      gap: 12px;
    }

    .username {
      font-weight: 600;
      color: #ff5722;
    }

    .login-btn {
      margin-left: 15px;
      background: #ff5722;
      border: none;
      padding: 8px 18px;
      color: white;
      border-radius: 20px;
      cursor: pointer;
      font-size: 14px;
      transition: 0.3s;
    }

    .login-btn:hover {
      background: #e64a19;
    }
  </style>
</head>
<body>

  <!-- Navigation Bar (same as Home.jsp) -->
  <nav>
    <a href="HomeServlet" class="logo">FoodMate</a>
    
    <div class="nav-center">
      <form action="search" method="get">
        <input type="text" name="query" placeholder="Search restaurants or dishes..." />
        <button type="submit">🔍</button>
      </form>
    </div>
    
    <div class="nav-right">
      <%
        String username = (String) session.getAttribute("username");
        if (username != null) {
      %>
        <div class="user-info">
          <span class="username">Hi, <%= username %>!</span>
          <a href="HomeServlet">Home</a>
          <a href="cart.jsp">Cart</a>
          <a href="logout">Logout</a>
        </div>
      <%
        } else {
      %>
        <a href="HomeServlet">Home</a>
        <a href="contact">Contact</a>
        <button class="login-btn" onclick="location.href='login.jsp'">Login</button>
      <%
        }
      %>
    </div>
  </nav>

  <!-- Menu Content (your original layout) -->
  <div class="container">
    <h1 class="menu-title">
      🍽️ <%= request.getAttribute("restName") != null ? request.getAttribute("restName") : "Restaurant" %> Menu
    </h1>

    <div class="menu-grid">
      <%
        List<Menu> men = (List<Menu>) request.getAttribute("allmenu");
        if (men != null && !men.isEmpty()) {
          for (Menu m : men) {
      %>
        <a href="cart?action=add&restId=<%= m.getRestId() %>&quantity=1&itemId=<%= m.getMenuId()%>" 
           class="menu-card" style="text-decoration: none;">
          <img src="<%= m.getImagePath() %>" alt="<%= m.getItemName() %>" class="menu-img" />
          <div class="menu-details">
            <h2 class="item-name"><%= m.getItemName() %></h2>
            <p class="description"><%= m.getDescription() %></p>
            <div class="info-row">
              <span class="price">₹<%= m.getPrice() %></span>
              <span class="rating">⭐ <%= m.getRatings() %></span>
            </div>
          </div>
        </a>
      <%
          }
        } else {
      %>
        <p style="text-align:center; padding: 40px; color: #666;">No menu items available.</p>
      <%
        }
      %>
    </div>
  </div>

</body>
</html>