<%@ page import="com.tap.model.Restaurant, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>FoodMate</title>
  <style>
    /* Reset */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background: #f8f9fa;
      color: #333;
    }

    /* Navbar */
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
      width: 350px;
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

    /* Container */
    .container {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
      gap: 20px;
      padding: 30px 40px;
    }

    /* Restaurant Card */
    .card {
      background: #fff;
      border-radius: 16px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.08);
      overflow: hidden;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .card:hover {
      transform: translateY(-6px);
      box-shadow: 0 6px 18px rgba(0,0,0,0.15);
    }

    .card img {
      width: 100%;
      height: 160px;
      object-fit: cover;
    }

    .card-content {
      padding: 15px;
    }

    .card-content h3 {
      font-size: 18px;
      margin-bottom: 6px;
      color: #333;
    }

    .card-content p {
      font-size: 14px;
      color: #666;
      margin-bottom: 10px;
    }

    .info {
      display: flex;
      justify-content: space-between;
      font-size: 14px;
      color: #444;
    }

    .rating {
      background: #388e3c;
      color: #fff;
      padding: 2px 8px;
      border-radius: 12px;
      font-size: 13px;
      font-weight: bold;
    }
  </style>
</head>
<body>

  <!-- Navigation Bar -->
  <nav>
    <a href="HomeServlet" class="logo">FoodMate</a>
    
    <div class="nav-center">
      <form action="HomeServlet" method="get">
        <input type="text" name="query" placeholder="Search restaurants" required>
        <button type="submit" style="background:none; border:none; cursor:pointer; font-size:16px;">&#128269;</button>
      </form>
    </div>
    
    <div class="nav-right">
      <%
        String username = (String) request.getAttribute("username");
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

  <!-- Restaurant Cards -->
  <div class="container">
    <%
      List<Restaurant> rest = (List<Restaurant>) request.getAttribute("allRest");
      if (rest != null && !rest.isEmpty()) {
        for (Restaurant r : rest) {
    %>
      <a href="menu?restaurantId=<%= r.getRestId() %>" style="text-decoration: none; color: inherit;">
        <div class="card">
          <img src="<%= r.getImagePath() %>" alt="<%= r.getName() %>">
          <div class="card-content">
            <h3><%= r.getName() %></h3>
            <p><%= r.getCuisineType() %></p>
            <div class="info">
              <span class="rating"><%= r.getRating() %> ★</span>
              <span><%= r.getDeliveryTime() %></span>
            </div>
          </div>
        </div>
      </a>
    <%
        }
      } else {
    %>
      <p style="text-align: center; padding: 40px; color: #666;">No restaurants available.</p>
    <%
      }
    %>
  </div>

</body>
</html>