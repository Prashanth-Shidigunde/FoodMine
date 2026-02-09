<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Login • FoodMate</title>
  <link rel="icon" type="image/png" href="images/food app header logo.png" />
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%);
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
      animation: float 15s infinite ease-in-out;
    }

    @keyframes float {
      0%, 100% { transform: translateY(0) rotate(0deg); }
      50% { transform: translateY(-20px) rotate(10deg); }
    }

    .login-container {
      background: white;
      border-radius: 24px;
      box-shadow: 0 15px 50px rgba(255, 87, 34, 0.25);
      padding: 40px;
      width: 100%;
      max-width: 420px;
      position: relative;
      z-index: 10;
      animation: slideUp 0.6s cubic-bezier(0.165, 0.84, 0.44, 1) forwards;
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
      margin-bottom: 30px;
    }

    .logo h1 {
      color: #ff5722;
      font-size: 32px;
      font-weight: 800;
      letter-spacing: -0.5px;
    }

    .logo p {
      color: #666;
      font-size: 15px;
      margin-top: 8px;
    }

    .input-group {
      margin-bottom: 20px;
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
      border-color: #ff5722;
      box-shadow: 0 0 0 3px rgba(255, 87, 34, 0.15);
    }

    .input-group input::placeholder {
      color: #aaa;
    }

    .btn {
      width: 100%;
      padding: 14px;
      background: linear-gradient(to right, #ff5722, #ff8a5c);
      color: white;
      border: none;
      border-radius: 14px;
      font-size: 17px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s;
      letter-spacing: 0.5px;
      box-shadow: 0 4px 15px rgba(255, 87, 34, 0.3);
    }

    .btn:hover {
      background: linear-gradient(to right, #e64a19, #ff7043);
      transform: translateY(-2px);
      box-shadow: 0 6px 20px rgba(255, 87, 34, 0.4);
    }

    .btn:active {
      transform: translateY(0);
    }

    .footer {
      text-align: center;
      margin-top: 25px;
      color: #777;
      font-size: 14px;
    }

    .footer a {
      color: #ff5722;
      text-decoration: none;
      font-weight: 600;
    }

    .footer a:hover {
      text-decoration: underline;
    }

    /* Responsive */
    @media (max-width: 480px) {
      .login-container {
        padding: 30px 20px;
      }
    }
  </style>
</head>
<body>
  <!-- Floating food background -->
  <%
    String[] emojis = {"🍕", "🍔", "🍟", "🍗", "🥗", "🌮", "🍝", "🍲", "🍱", "🍛"};
    for (int i = 0; i < 15; i++) {
      out.println("<div class='food-bg' style='"
          + "left:" + (Math.random() * 100) + "%;"
          + "top:" + (Math.random() * 100) + "%;"
          + "animation-delay:" + (Math.random() * 10) + "s;"
          + "font-size:" + (18 + Math.random() * 12) + "px;'>"
          + emojis[(int)(Math.random() * emojis.length)] + "</div>");
    }
  %>

  <div class="login-container">
    <div class="logo">
      <h1>FoodMate</h1>
      <p>Delicious food, just a click away</p>
    </div>

    <form action="login" method="post">
      <div class="input-group">
        <input type="text" name="username" placeholder="Username or Email" required autocomplete="username" />
      </div>
      <div class="input-group">
        <input type="password" name="password" placeholder="Password" required autocomplete="current-password" />
      </div>
      <button type="submit" class="btn">Sign In to Your Account</button>
    </form>

    <div class="footer">
      <p>Don't have an account? <a href="register.jsp">Sign up</a></p>
    </div>
  </div>

  <!-- Optional: Add error message support -->
  <%
    String error = request.getParameter("error");
    if ("1".equals(error)) {
  %>
    <script>
      alert("Invalid username or password. Please try again.");
    </script>
  <%
    }
  %>
</body>
</html>