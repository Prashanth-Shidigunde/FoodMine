<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmed! 🎉</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
            position: relative;
        }
        
        /* Confetti particles */
        .confetti {
            position: absolute;
            width: 10px;
            height: 10px;
            background-color: #f00;
            opacity: 0;
        }
        
        .success-container {
            background: white;
            border-radius: 24px;
            padding: 40px;
            text-align: center;
            max-width: 500px;
            width: 90%;
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
            transform: scale(0.8);
            opacity: 0;
            animation: popIn 0.6s cubic-bezier(0.175, 0.885, 0.32, 1.275) forwards;
            position: relative;
            z-index: 10;
        }
        
        @keyframes popIn {
            0% {
                transform: scale(0.8);
                opacity: 0;
            }
            70% {
                transform: scale(1.05);
            }
            100% {
                transform: scale(1);
                opacity: 1;
            }
        }
        
        .checkmark {
            width: 120px;
            height: 120px;
            margin: 0 auto 25px;
            position: relative;
            transform: rotate(45deg);
        }
        
        .checkmark__circle {
            position: absolute;
            width: 100%;
            height: 100%;
            border-radius: 50%;
            background: #4CAF50;
            opacity: 0;
            animation: scaleCircle 0.8s ease-out forwards;
        }
        
        @keyframes scaleCircle {
            0% {
                transform: scale(0);
                opacity: 1;
            }
            80% {
                transform: scale(1.1);
            }
            100% {
                transform: scale(1);
                opacity: 1;
            }
        }
        
        .checkmark__check {
            position: absolute;
            width: 40px;
            height: 80px;
            background: white;
            transform: rotate(45deg);
            top: 20px;
            left: 40px;
            opacity: 0;
            animation: drawCheck 0.5s 0.3s ease forwards;
        }
        
        @keyframes drawCheck {
            0% {
                height: 0;
                width: 0;
                opacity: 1;
            }
            50% {
                height: 0;
                width: 40px;
                opacity: 1;
            }
            100% {
                height: 80px;
                width: 40px;
                opacity: 1;
            }
        }
        
        h1 {
            font-size: 28px;
            color: #333;
            margin-bottom: 15px;
            font-weight: 700;
        }
        
        .order-id {
            background: #f8f9fa;
            padding: 12px;
            border-radius: 12px;
            margin: 20px 0;
            font-size: 18px;
            font-weight: 600;
            color: #e74c3c;
            letter-spacing: 1px;
        }
        
        .message {
            color: #666;
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 25px;
        }
        
        .delivery-time {
            background: #e8f5e9;
            color: #2e7d32;
            padding: 10px;
            border-radius: 10px;
            font-weight: 600;
            margin: 15px 0;
        }
        
        .btn {
            background: linear-gradient(135deg, #ff6f61, #ff8e53);
            color: white;
            border: none;
            padding: 14px 32px;
            font-size: 16px;
            border-radius: 50px;
            cursor: pointer;
            font-weight: 600;
            transition: transform 0.3s, box-shadow 0.3s;
            margin-top: 10px;
            text-decoration: none;
            display: inline-block;
            box-shadow: 0 4px 15px rgba(255, 111, 97, 0.4);
        }
        
        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(255, 111, 97, 0.6);
        }
        
        .btn:active {
            transform: translateY(0);
        }
        
        /* Floating food emojis */
        .food-emoji {
            position: absolute;
            font-size: 24px;
            opacity: 0;
            z-index: 1;
        }
    </style>
</head>
<body>
    <div class="success-container">
        <div class="checkmark">
            <div class="checkmark__circle"></div>
            <div class="checkmark__check"></div>
        </div>
        
        <h1>Order Confirmed!</h1>
        <div class="order-id">Order ID: <%= request.getParameter("orderId") != null ? request.getParameter("orderId") : "12345" %></div>
        
        <p class="message">Your delicious meal is being prepared by our chef! 🍳</p>
        <div class="delivery-time">🕒 Estimated delivery: 30-45 minutes</div>
        
        <a href="HomeServlet" class="btn">Order Again</a>
    </div>

    <script>
        // Create confetti effect
        function createConfetti() {
            const colors = ['#ff6b6b', '#4ecdc4', '#45b7d1', '#96ceb4', '#feca57', '#ff9ff3'];
            const container = document.body;
            const confettiCount = 150;
            
            for (let i = 0; i < confettiCount; i++) {
                const confetti = document.createElement('div');
                confetti.className = 'confetti';
                confetti.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
                confetti.style.left = Math.random() * 100 + 'vw';
                confetti.style.top = '-10px';
                confetti.style.width = Math.random() * 10 + 5 + 'px';
                confetti.style.height = Math.random() * 10 + 5 + 'px';
                confetti.style.opacity = '0';
                container.appendChild(confetti);
                
                // Animate
                const animation = confetti.animate([
                    { transform: 'translateY(0) rotate(0deg)', opacity: 0 },
                    { opacity: 1, offset: 0.1 },
                    { transform: `translateY(${window.innerHeight}px) rotate(${Math.random() * 360}deg)`, opacity: 0 }
                ], {
                    duration: Math.random() * 3000 + 2000,
                    easing: 'cubic-bezier(0.1, 0.8, 0.2, 1)'
                });
                
                // Remove after animation
                animation.onfinish = () => confetti.remove();
            }
        }
        
        // Create floating food emojis
        function createFoodEmojis() {
            const emojis = ['🍕', '🍔', '🍟', '🍗', '🥗', '🌮', '🍝', '🍲'];
            const container = document.body;
            
            for (let i = 0; i < 8; i++) {
                setTimeout(() => {
                    const emoji = document.createElement('div');
                    emoji.className = 'food-emoji';
                    emoji.textContent = emojis[Math.floor(Math.random() * emojis.length)];
                    emoji.style.left = Math.random() * 80 + 10 + 'vw';
                    emoji.style.top = Math.random() * 30 + 10 + 'vh';
                    emoji.style.opacity = '0';
                    emoji.style.fontSize = Math.random() * 20 + 20 + 'px';
                    container.appendChild(emoji);
                    
                    emoji.animate([
                        { transform: 'translateY(0) rotate(0deg)', opacity: 0 },
                        { opacity: 1, offset: 0.2 },
                        { transform: `translateY(-100px) rotate(${Math.random() * 360}deg)`, opacity: 0 }
                    ], {
                        duration: 3000,
                        easing: 'ease-out'
                    });
                    
                    setTimeout(() => emoji.remove(), 3000);
                }, i * 300);
            }
        }
        
        // Start animations when page loads
        window.addEventListener('load', () => {
            setTimeout(createConfetti, 500);
            setTimeout(createFoodEmojis, 1000);
        });
    </script>
</body>
</html>