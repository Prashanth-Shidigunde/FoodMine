<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Register • FoodMate</title>
  <link rel="icon" type="image/png" href="images/food app header logo.png" />
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background: linear-gradient(135deg, #e0f7fa 0%, #b3e5fc 100%);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 20px;
      position: relative;
      overflow: hidden;
    }

    /* Floating food emojis */
    .food-bg {
      position: absolute;
      font-size: 24px;
      opacity: 0.1;
      z-index: 0;
      animation: float 18s infinite ease-in-out;
    }

    @keyframes float {
      0%, 100% { transform: translateY(0) rotate(0deg); }
      50% { transform: translateY(-25px) rotate(-8deg); }
    }

    .register-container {
      background: white;
      border-radius: 24px;
      box-shadow: 0 15px 50px rgba(0, 150, 136, 0.25);
      padding: 40px;
      width: 100%;
      max-width: 450px;
      position: relative;
      z-index: 10;
      animation: slideUp 0.7s cubic-bezier(0.165, 0.84, 0.44, 1) forwards;
      opacity: 0;
      transform: translateY(30px);
    }

    @keyframes slideUp {
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .logo {
      text-align: center;
      margin-bottom: 25px;
    }

    .logo h1 {
      color: #009688;
      font-size: 32px;
      font-weight: 800;
      letter-spacing: -0.5px;
    }

    .logo p {
      color: #555;
      font-size: 15px;
      margin-top: 8px;
    }

    .input-group {
      margin-bottom: 18px;
      position: relative;
    }

    .input-group input {
      width: 100%;
      padding: 14px 16px;
      border: 2px solid #f0f0f0;
      border-radius: 14px;
      font-size: 16px;
      transition: all 0.3s;
      outline: none;
    }

    .input-group input:focus {
      border-color: #009688;
      box-shadow: 0 0 0 3px rgba(0, 150, 136, 0.15);
    }

    .input-group input::placeholder {
      color: #aaa;
    }

    .btn {
      width: 100%;
      padding: 14px;
      background: linear-gradient(to right, #009688, #26a69a);
      color: white;
      border: none;
      border-radius: 14px;
      font-size: 17px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s;
      letter-spacing: 0.5px;
      box-shadow: 0 4px 15px rgba(0, 150, 136, 0.3);
    }

    .btn:hover {
      background: linear-gradient(to right, #00796b, #26a69a);
      transform: translateY(-2px);
      box-shadow: 0 6px 20px rgba(0, 150, 136, 0.4);
    }

    .btn:active {
      transform: translateY(0);
    }

    .footer {
      text-align: center;
      margin-top: 25px;
      color: #666;
      font-size: 14px;
    }

    .footer a {
      color: #009688;
      text-decoration: none;
      font-weight: 600;
    }

    .footer a:hover {
      text-decoration: underline;
    }

    .form-row {
      display: flex;
      gap: 12px;
    }

    .form-row .input-group {
      flex: 1;
    }

    @media (max-width: 480px) {
      .form-row {
        flex-direction: column;
        gap: 18px;
      }
      .register-container {
        padding: 30px 20px;
      }
    }
  </style>
</head>
<body>
  <!-- Floating food background -->
  <%
    String[] emojis = {"🥗", "🥑", "🥦", "🥕", "🍎", "🍌", "🍇", "🍓", "🥝", "🍒"};
    for (int i = 0; i < 15; i++) {
      out.println("<div class='food-bg' style='"
          + "left:" + (Math.random() * 100) + "%;"
          + "top:" + (Math.random() * 100) + "%;"
          + "animation-delay:" + (Math.random() * 12) + "s;"
          + "font-size:" + (18 + Math.random() * 12) + "px;'>"
          + emojis[(int)(Math.random() * emojis.length)] + "</div>");
    }
  %>

  <div class="register-container">
    <div class="logo">
      <h1>Join FoodMate</h1>
      <p>Create your account to order delicious food</p>
    </div>

    <form action="register" method="post">
      <div class="input-group">
        <input type="text" name="name" placeholder="Full Name" required />
      </div>
      
      <div class="input-group">
        <input type="email" name="email" placeholder="Email Address" required />
      </div>
      
      <div class="input-group">
        <input type="text" name="phone" placeholder="Phone Number" required />
      </div>
      
      <div class="input-group">
        <input type="text" name="address" placeholder="Delivery Address" required />
      </div>
      
      <div class="form-row">
        <div class="input-group">
          <input type="text" name="username" placeholder="Username" required />
        </div>
        <div class="input-group">
          <input type="password" name="password" placeholder="Password" required minlength="6" />
        </div>
      </div>

      <button type="submit" class="btn">Create My Account</button>
    </form>

    <div class="footer">
      <p>Already have an account? <a href="login.jsp">Sign in</a></p>
    </div>
  </div>

  <!-- Optional: Error handling -->
  <%
    String error = request.getParameter("error");
    if ("email".equals(error)) {
  %>
    <script>
      alert("Email already exists. Please use a different email.");
    </script>
  <%
    } else if ("user".equals(error)) {
  %>
    <script>
      alert("Username already taken. Please choose another.");
    </script>
  <%
    }
  %>
</body>
</html>