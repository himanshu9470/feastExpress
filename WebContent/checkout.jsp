<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Checkout — FeastExpress</title>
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
                        --gray-400: #ADB5BD;
                        --gray-600: #6C757D;
                        --gray-800: #343A40;
                        --white: #FFFFFF;
                        --green: #2E7D32;
                        --radius: 12px;
                        --radius-lg: 20px;
                        --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.08);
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

                    .page-header {
                        background: linear-gradient(135deg, #FFF5F0, #FFFBF5);
                        padding: 3rem 2rem 2rem;
                        text-align: center;
                    }

                    .page-header h1 {
                        font-size: 2.2rem;
                        font-weight: 800;
                        color: var(--dark);
                        margin-bottom: 0.5rem;
                    }

                    .page-header p {
                        color: var(--gray-600);
                        font-size: 1.05rem;
                    }

                    .container {
                        max-width: 900px;
                        margin: 0 auto;
                        padding: 2rem;
                    }

                    .checkout-grid {
                        display: grid;
                        grid-template-columns: 1.4fr 1fr;
                        gap: 1.5rem;
                    }

                    /* Order Summary */
                    .order-summary {
                        background: var(--white);
                        border-radius: var(--radius-lg);
                        box-shadow: var(--shadow-md);
                        padding: 1.5rem;
                    }

                    .order-summary h2 {
                        font-size: 1.2rem;
                        font-weight: 800;
                        color: var(--dark);
                        margin-bottom: 1rem;
                        padding-bottom: 0.8rem;
                        border-bottom: 2px solid var(--gray-100);
                    }

                    .order-item {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        padding: 0.7rem 0;
                        border-bottom: 1px solid var(--gray-50);
                    }

                    .order-item:last-of-type {
                        border-bottom: none;
                    }

                    .order-item-name {
                        font-weight: 600;
                        font-size: 0.9rem;
                    }

                    .order-item-qty {
                        color: var(--gray-600);
                        font-size: 0.82rem;
                    }

                    .order-item-price {
                        font-weight: 700;
                        color: var(--primary);
                    }

                    .order-total {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        padding-top: 1rem;
                        margin-top: 0.5rem;
                        border-top: 2px solid var(--gray-200);
                        font-weight: 800;
                        font-size: 1.15rem;
                    }

                    .order-total .amount {
                        color: var(--primary);
                        font-size: 1.3rem;
                    }

                    /* Delivery Form */
                    .delivery-form {
                        background: var(--white);
                        border-radius: var(--radius-lg);
                        box-shadow: var(--shadow-md);
                        padding: 1.5rem;
                    }

                    .delivery-form h2 {
                        font-size: 1.2rem;
                        font-weight: 800;
                        color: var(--dark);
                        margin-bottom: 1rem;
                        padding-bottom: 0.8rem;
                        border-bottom: 2px solid var(--gray-100);
                    }

                    .form-group {
                        margin-bottom: 1.2rem;
                    }

                    .form-group label {
                        display: block;
                        font-weight: 600;
                        font-size: 0.88rem;
                        color: var(--dark);
                        margin-bottom: 0.4rem;
                    }

                    .form-group input,
                    .form-group textarea,
                    .form-group select {
                        width: 100%;
                        padding: 0.75rem 1rem;
                        border: 2px solid var(--gray-200);
                        border-radius: var(--radius);
                        font-family: inherit;
                        font-size: 0.9rem;
                        transition: border-color 0.2s;
                        background: var(--white);
                    }

                    .form-group input:focus,
                    .form-group textarea:focus,
                    .form-group select:focus {
                        outline: none;
                        border-color: var(--primary);
                    }

                    .form-group textarea {
                        resize: vertical;
                        min-height: 80px;
                    }

                    .payment-options {
                        display: flex;
                        flex-direction: column;
                        gap: 0.6rem;
                    }

                    .payment-option {
                        display: flex;
                        align-items: center;
                        gap: 0.8rem;
                        padding: 0.8rem 1rem;
                        border: 2px solid var(--gray-200);
                        border-radius: var(--radius);
                        cursor: pointer;
                        transition: all 0.2s;
                    }

                    .payment-option:hover {
                        border-color: var(--primary-dark);
                    }

                    .payment-option.selected {
                        border-color: var(--primary);
                        background: rgba(255, 107, 53, 0.04);
                    }

                    .payment-option input[type="radio"] {
                        accent-color: var(--primary);
                        width: 18px;
                        height: 18px;
                    }

                    .payment-option span {
                        font-weight: 600;
                        font-size: 0.9rem;
                    }

                    .btn {
                        display: inline-flex;
                        align-items: center;
                        justify-content: center;
                        gap: 8px;
                        padding: 0.9rem 2rem;
                        font-size: 1rem;
                        font-weight: 700;
                        border: none;
                        border-radius: 12px;
                        cursor: pointer;
                        text-decoration: none;
                        transition: all 0.3s;
                        font-family: inherit;
                        width: 100%;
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

                    .back-link {
                        display: block;
                        text-align: center;
                        margin-top: 1rem;
                        color: var(--gray-600);
                        text-decoration: none;
                        font-weight: 500;
                        font-size: 0.9rem;
                    }

                    .back-link:hover {
                        color: var(--primary);
                    }

                    @media (max-width:750px) {
                        .checkout-grid {
                            grid-template-columns: 1fr;
                        }
                    }
                </style>
            </head>

            <body>
                <nav class="navbar">
                    <div class="nav-inner">
                        <a href="home.jsp" class="logo">🍽️ Feast<span>Express</span></a>
                        <div class="nav-links">
                        		<a href="home.jsp">🏠 Home</a>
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

                <div class="page-header">
                    <h1>📦 Checkout</h1>
                    <p>Almost there! Confirm your delivery details</p>
                </div>

                <div class="container">
                    <form action="checkout" method="post">
                        <div class="checkout-grid">
                            <!-- Delivery Details -->
                            <div class="delivery-form">
                                <h2>📍 Delivery Details</h2>
                                <div class="form-group">
                                    <label>Full Name</label>
                                    <input type="text" name="fullName" value="${sessionScope.userNameDisplay}" required>
                                </div>
                                <div class="form-group">
                                    <label>Delivery Address</label>
                                    <textarea name="deliveryAddress" placeholder="Enter your full delivery address..."
                                        required></textarea>
                                </div>
                                <div class="form-group">
                                    <label>Phone Number</label>
                                    <input type="tel" name="phone" placeholder="Your contact number" required>
                                </div>

                                <h2 style="margin-top:1.5rem;">💳 Payment Method</h2>
                                <div class="payment-options">
                                    <label class="payment-option selected"
                                        onclick="this.parentElement.querySelectorAll('.payment-option').forEach(o=>o.classList.remove('selected'));this.classList.add('selected');">
                                        <input type="radio" name="paymentMethod" value="Cash on Delivery" checked>
                                        <span>💵 Cash on Delivery</span>
                                    </label>
                                    <label class="payment-option"
                                        onclick="this.parentElement.querySelectorAll('.payment-option').forEach(o=>o.classList.remove('selected'));this.classList.add('selected');">
                                        <input type="radio" name="paymentMethod" value="Credit Card">
                                        <span>💳 Credit / Debit Card</span>
                                    </label>
                                    <label class="payment-option"
                                        onclick="this.parentElement.querySelectorAll('.payment-option').forEach(o=>o.classList.remove('selected'));this.classList.add('selected');">
                                        <input type="radio" name="paymentMethod" value="UPI">
                                        <span>📱 UPI Payment</span>
                                    </label>
                                </div>
                            </div>

                            <!-- Order Summary -->
                            <div>
                                <div class="order-summary">
                                    <h2>🧾 Order Summary</h2>
                                    <c:forEach var="item" items="${cartItems}">
                                        <div class="order-item">
                                            <div>
                                                <div class="order-item-name">${item.itemName}</div>
                                                <div class="order-item-qty">× ${item.quantity}</div>
                                            </div>
                                            <div class="order-item-price">
                                                $
                                                <fmt:formatNumber value="${item.totalPrice}" type="number"
                                                    minFractionDigits="2" maxFractionDigits="2" />
                                            </div>
                                        </div>
                                    </c:forEach>

                                    <div class="order-item" style="border-bottom:none;">
                                        <div class="order-item-name" style="color:var(--green);">Delivery Fee</div>
                                        <div class="order-item-price" style="color:var(--green);">FREE</div>
                                    </div>

                                    <div class="order-total">
                                        <span>Total</span>
                                        <span class="amount">$
                                            <fmt:formatNumber value="${cartTotal}" type="number" minFractionDigits="2"
                                                maxFractionDigits="2" />
                                        </span>
                                    </div>
                                </div>

                                <button type="submit" class="btn btn-primary" style="margin-top:1.5rem;">
                                    🎉 Place Order — $
                                    <fmt:formatNumber value="${cartTotal}" type="number" minFractionDigits="2"
                                        maxFractionDigits="2" />
                                </button>
                                <a href="cart" class="back-link">← Back to Cart</a>
                            </div>
                        </div>
                    </form>
                </div>
            </body>

            </html>