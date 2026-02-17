<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Order Confirmed — FeastExpress</title>
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap"
                    rel="stylesheet">
                <style>
                    :root {
                        --primary: #FF6B35;
                        --primary-dark: #E85D26;
                        --dark: #1A1A2E;
                        --gray-50: #F8F9FA;
                        --gray-100: #F1F3F5;
                        --gray-200: #E9ECEF;
                        --gray-600: #6C757D;
                        --gray-800: #343A40;
                        --white: #FFFFFF;
                        --green: #2E7D32;
                        --green-light: #E8F5E9;
                        --radius: 12px;
                        --radius-lg: 20px;
                        --shadow-md: 0 4px 14px rgba(0, 0, 0, 0.1);
                        --shadow-lg: 0 10px 40px rgba(0, 0, 0, 0.12);
                    }

                    * {
                        margin: 0;
                        padding: 0;
                        box-sizing: border-box;
                    }

                    body {
                        font-family: 'Inter', sans-serif;
                        color: var(--gray-800);
                        background: var(--gray-50);
                        min-height: 100vh;
                    }

                    .navbar {
                        position: sticky;
                        top: 0;
                        z-index: 100;
                        background: rgba(255, 255, 255, 0.95);
                        backdrop-filter: blur(20px);
                        border-bottom: 1px solid rgba(0, 0, 0, 0.06);
                    }

                    .nav-inner {
                        max-width: 1200px;
                        margin: 0 auto;
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        padding: 0.9rem 2rem;
                    }

                    .logo {
                        font-size: 1.5rem;
                        font-weight: 800;
                        text-decoration: none;
                        color: var(--primary);
                    }

                    .logo span {
                        color: var(--dark);
                    }

                    .nav-links {
                        display: flex;
                        gap: 0.5rem;
                        align-items: center;
                    }

                    .nav-links a {
                        color: var(--gray-600);
                        text-decoration: none;
                        font-weight: 500;
                        padding: 0.5rem 1rem;
                        border-radius: 10px;
                        font-size: 0.9rem;
                        transition: all 0.2s;
                    }

                    .nav-links a:hover {
                        color: var(--primary);
                        background: rgba(255, 107, 53, 0.08);
                    }

                    .nav-links .btn-nav {
                        background: var(--primary);
                        color: var(--white) !important;
                        font-weight: 600;
                    }

                    .confirmation-wrapper {
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        min-height: 80vh;
                        padding: 2rem;
                    }

                    .confirmation-card {
                        background: var(--white);
                        border-radius: var(--radius-lg);
                        box-shadow: var(--shadow-lg);
                        max-width: 560px;
                        width: 100%;
                        padding: 3rem 2.5rem;
                        text-align: center;
                        position: relative;
                        overflow: hidden;
                    }

                    .confirmation-card::before {
                        content: '';
                        position: absolute;
                        top: 0;
                        left: 0;
                        right: 0;
                        height: 5px;
                        background: linear-gradient(90deg, var(--primary), var(--green), var(--primary));
                    }

                    .success-icon {
                        width: 90px;
                        height: 90px;
                        border-radius: 50%;
                        background: var(--green-light);
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 3rem;
                        margin: 0 auto 1.5rem;
                        animation: bounceIn 0.6s ease;
                    }

                    @keyframes bounceIn {
                        0% {
                            transform: scale(0);
                            opacity: 0;
                        }

                        50% {
                            transform: scale(1.2);
                        }

                        100% {
                            transform: scale(1);
                            opacity: 1;
                        }
                    }

                    .confirmation-card h1 {
                        font-size: 1.8rem;
                        font-weight: 900;
                        color: var(--dark);
                        margin-bottom: 0.5rem;
                    }

                    .confirmation-card .subtitle {
                        color: var(--gray-600);
                        font-size: 1.05rem;
                        margin-bottom: 2rem;
                        line-height: 1.6;
                    }

                    .order-details {
                        background: var(--gray-50);
                        border-radius: var(--radius);
                        padding: 1.2rem;
                        margin-bottom: 1.5rem;
                        text-align: left;
                    }

                    .detail-row {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        padding: 0.5rem 0;
                        font-size: 0.9rem;
                    }

                    .detail-row:not(:last-child) {
                        border-bottom: 1px solid var(--gray-200);
                    }

                    .detail-label {
                        color: var(--gray-600);
                        font-weight: 500;
                    }

                    .detail-value {
                        font-weight: 700;
                        color: var(--dark);
                    }

                    .detail-value.amount {
                        color: var(--primary);
                        font-size: 1.1rem;
                    }

                    .delivery-estimate {
                        display: inline-flex;
                        align-items: center;
                        gap: 8px;
                        background: rgba(255, 107, 53, 0.1);
                        color: var(--primary);
                        padding: 0.6rem 1.2rem;
                        border-radius: 20px;
                        font-weight: 700;
                        font-size: 0.9rem;
                        margin-bottom: 2rem;
                    }

                    .btn-group {
                        display: flex;
                        gap: 1rem;
                        flex-wrap: wrap;
                        justify-content: center;
                    }

                    .btn {
                        display: inline-flex;
                        align-items: center;
                        gap: 8px;
                        padding: 0.85rem 1.8rem;
                        font-size: 0.95rem;
                        font-weight: 600;
                        border: none;
                        border-radius: 12px;
                        cursor: pointer;
                        text-decoration: none;
                        transition: all 0.3s;
                        font-family: inherit;
                    }

                    .btn-primary {
                        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
                        color: var(--white);
                        box-shadow: 0 4px 15px rgba(255, 107, 53, 0.3);
                    }

                    .btn-primary:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 8px 25px rgba(255, 107, 53, 0.4);
                    }

                    .btn-outline {
                        background: var(--white);
                        color: var(--dark);
                        border: 2px solid var(--gray-200);
                    }

                    .btn-outline:hover {
                        border-color: var(--primary);
                        color: var(--primary);
                        transform: translateY(-2px);
                    }

                    /* Confetti animation */
                    .confetti {
                        position: fixed;
                        top: 0;
                        left: 0;
                        width: 100%;
                        height: 100%;
                        pointer-events: none;
                        z-index: 999;
                        overflow: hidden;
                    }

                    .confetti-piece {
                        position: absolute;
                        width: 10px;
                        height: 10px;
                        border-radius: 2px;
                        animation: confettiFall 3s ease forwards;
                    }

                    @keyframes confettiFall {
                        0% {
                            transform: translateY(-100px) rotate(0deg);
                            opacity: 1;
                        }

                        100% {
                            transform: translateY(100vh) rotate(720deg);
                            opacity: 0;
                        }
                    }
                </style>
            </head>

            <body>
                <nav class="navbar">
                    <div class="nav-inner">
                        <a href="home.jsp" class="logo">🍽️ Feast<span>Express</span></a>
                        <div class="nav-links">
                            <a href="menu">Menu</a>
                            <a href="restaurants">Restaurants</a>
                            <a href="cart">🛒 Cart</a>
                            <c:choose>
                                <c:when test="${not empty sessionScope.user}">
                                    <a href="logout" class="btn-nav">Logout</a>
                                </c:when>
                                <c:otherwise>
                                    <a href="login.jsp">Login</a>
                                    <a href="register.jsp" class="btn-nav">Sign Up</a>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </nav>

                <!-- Confetti -->
                <div class="confetti" id="confetti"></div>

                <div class="confirmation-wrapper">
                    <div class="confirmation-card">
                        <div class="success-icon">✅</div>
                        <h1>Order Confirmed!</h1>
                        <p class="subtitle">
                            Thank you for your order! Your delicious food is being prepared and will be on its way soon.
                            🎉
                        </p>

                        <div class="delivery-estimate">🕐 Estimated delivery: 25–35 minutes</div>

                        <div class="order-details">
                            <div class="detail-row">
                                <span class="detail-label">Order Number</span>
                                <span class="detail-value">#${orderNumber}</span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Items Ordered</span>
                                <span class="detail-value">${itemCount} item(s)</span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Payment</span>
                                <span class="detail-value">${paymentMethod}</span>
                            </div>
                            <c:if test="${not empty deliveryAddress}">
                                <div class="detail-row">
                                    <span class="detail-label">Delivery To</span>
                                    <span class="detail-value">${deliveryAddress}</span>
                                </div>
                            </c:if>
                            <div class="detail-row">
                                <span class="detail-label">Total Paid</span>
                                <span class="detail-value amount">$
                                    <fmt:formatNumber value="${orderTotal}" type="number" minFractionDigits="2"
                                        maxFractionDigits="2" />
                                </span>
                            </div>
                        </div>

                        <div class="btn-group">
                            <a href="menu" class="btn btn-primary">🍔 Order More</a>
                            <a href="home.jsp" class="btn btn-outline">🏠 Go Home</a>
                        </div>
                    </div>
                </div>

                <script>
                    // Generate confetti on load
                    (function () {
                        var container = document.getElementById('confetti');
                        var colors = ['#FF6B35', '#FFC857', '#004E89', '#4CAF50', '#E74C3C', '#9C27B0'];
                        for (var i = 0; i < 50; i++) {
                            var piece = document.createElement('div');
                            piece.className = 'confetti-piece';
                            piece.style.left = Math.random() * 100 + '%';
                            piece.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
                            piece.style.animationDelay = Math.random() * 2 + 's';
                            piece.style.animationDuration = (2 + Math.random() * 2) + 's';
                            piece.style.width = (6 + Math.random() * 8) + 'px';
                            piece.style.height = (6 + Math.random() * 8) + 'px';
                            container.appendChild(piece);
                        }
                        // Remove confetti after animation
                        setTimeout(function () { container.innerHTML = ''; }, 5000);
                    })();
                </script>
            </body>

            </html>