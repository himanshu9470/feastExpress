<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Your Cart — FeastExpress</title>
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap"
                    rel="stylesheet">
                <style>
                    :root {
                        --primary: #FF6B35;
                        --primary-dark: #E85D26;
                        --primary-light: #FF8F65;
                        --dark: #1A1A2E;
                        --dark-light: #16213E;
                        --gray-50: #F8F9FA;
                        --gray-100: #F1F3F5;
                        --gray-200: #E9ECEF;
                        --gray-400: #ADB5BD;
                        --gray-600: #6C757D;
                        --gray-800: #343A40;
                        --white: #FFFFFF;
                        --green: #2E7D32;
                        --red: #E74C3C;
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

                    /* Navbar */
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

                    .nav-links .active {
                        color: var(--primary);
                        font-weight: 700;
                    }

                    .nav-links .btn-nav {
                        background: var(--primary);
                        color: var(--white) !important;
                        font-weight: 600;
                    }

                    .nav-links .btn-nav:hover {
                        background: var(--primary-dark);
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

                    /* Cart Table */
                    .cart-card {
                        background: var(--white);
                        border-radius: var(--radius-lg);
                        box-shadow: var(--shadow-md);
                        overflow: hidden;
                    }

                    .cart-item {
                        display: grid;
                        grid-template-columns: 1fr auto auto auto;
                        gap: 1.5rem;
                        align-items: center;
                        padding: 1.3rem 1.5rem;
                        border-bottom: 1px solid var(--gray-100);
                        transition: background 0.2s;
                    }

                    .cart-item:hover {
                        background: var(--gray-50);
                    }

                    .cart-item:last-child {
                        border-bottom: none;
                    }

                    .item-info h3 {
                        font-size: 1rem;
                        font-weight: 700;
                        color: var(--dark);
                        margin-bottom: 0.2rem;
                    }

                    .item-info p {
                        font-size: 0.85rem;
                        color: var(--gray-600);
                    }

                    .item-price {
                        font-weight: 700;
                        color: var(--primary);
                        font-size: 1rem;
                        white-space: nowrap;
                    }

                    .quantity-control {
                        display: flex;
                        align-items: center;
                        gap: 0.5rem;
                    }

                    .qty-btn {
                        width: 32px;
                        height: 32px;
                        border-radius: 8px;
                        border: 2px solid var(--gray-200);
                        background: var(--white);
                        font-size: 1.1rem;
                        font-weight: 700;
                        cursor: pointer;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        transition: all 0.2s;
                        color: var(--gray-800);
                    }

                    .qty-btn:hover {
                        border-color: var(--primary);
                        color: var(--primary);
                    }

                    .qty-value {
                        font-weight: 700;
                        font-size: 1rem;
                        min-width: 30px;
                        text-align: center;
                    }

                    .remove-btn {
                        background: none;
                        border: none;
                        color: var(--red);
                        font-size: 0.85rem;
                        font-weight: 600;
                        cursor: pointer;
                        padding: 0.4rem 0.8rem;
                        border-radius: 8px;
                        transition: all 0.2s;
                    }

                    .remove-btn:hover {
                        background: rgba(231, 76, 60, 0.1);
                    }

                    /* Cart Summary */
                    .cart-summary {
                        background: var(--white);
                        border-radius: var(--radius-lg);
                        box-shadow: var(--shadow-md);
                        padding: 1.5rem;
                        margin-top: 1.5rem;
                    }

                    .summary-row {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        padding: 0.6rem 0;
                        font-size: 0.95rem;
                    }

                    .summary-row.total {
                        border-top: 2px solid var(--gray-200);
                        margin-top: 0.5rem;
                        padding-top: 1rem;
                        font-size: 1.15rem;
                        font-weight: 800;
                    }

                    .summary-row.total .amount {
                        color: var(--primary);
                        font-size: 1.3rem;
                    }

                    .cart-actions {
                        display: flex;
                        gap: 1rem;
                        margin-top: 1.5rem;
                        flex-wrap: wrap;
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

                    .btn-danger {
                        background: var(--white);
                        color: var(--red);
                        border: 2px solid rgba(231, 76, 60, 0.3);
                    }

                    .btn-danger:hover {
                        background: rgba(231, 76, 60, 0.05);
                        border-color: var(--red);
                    }

                    /* Empty State */
                    .empty-state {
                        text-align: center;
                        padding: 5rem 2rem;
                    }

                    .empty-state .emoji {
                        font-size: 5rem;
                        margin-bottom: 1.5rem;
                    }

                    .empty-state h3 {
                        font-weight: 800;
                        color: var(--dark);
                        margin-bottom: 0.5rem;
                        font-size: 1.4rem;
                    }

                    .empty-state p {
                        color: var(--gray-600);
                        margin-bottom: 2rem;
                        font-size: 1.05rem;
                    }

                    @media (max-width:700px) {
                        .cart-item {
                            grid-template-columns: 1fr;
                            gap: 0.8rem;
                        }

                        .cart-actions {
                            flex-direction: column;
                        }

                        .btn {
                            justify-content: center;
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
                            <a href="cart" class="active">🛒 Cart</a>
                            <c:choose>
                                <c:when test="${not empty sessionScope.user}">
                                    <a href="profile">👤 Profile</a>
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
                    <h1>🛒 Your Cart</h1>
                    <p>Review your items and proceed to checkout</p>
                </div>

                <div class="container">
                    <c:choose>
                        <c:when test="${not empty cartItems}">
                            <div class="cart-card">
                                <c:forEach var="item" items="${cartItems}">
                                    <div class="cart-item">
                                        <div class="item-info">
                                            <h3>${item.itemName}</h3>
                                            <p>Unit price: $
                                                <fmt:formatNumber value="${item.price}" type="number"
                                                    minFractionDigits="2" maxFractionDigits="2" />
                                            </p>
                                        </div>
                                        <div class="quantity-control">
                                            <a href="cart?action=update&itemId=${item.menuItemId}&quantity=${item.quantity - 1}"
                                                class="qty-btn">−</a>
                                            <span class="qty-value">${item.quantity}</span>
                                            <a href="cart?action=update&itemId=${item.menuItemId}&quantity=${item.quantity + 1}"
                                                class="qty-btn">+</a>
                                        </div>
                                        <div class="item-price">
                                            $
                                            <fmt:formatNumber value="${item.totalPrice}" type="number"
                                                minFractionDigits="2" maxFractionDigits="2" />
                                        </div>
                                        <a href="cart?action=remove&itemId=${item.menuItemId}" class="remove-btn">✕
                                            Remove</a>
                                    </div>
                                </c:forEach>
                            </div>

                            <div class="cart-summary">
                                <div class="summary-row">
                                    <span>Subtotal</span>
                                    <span>$
                                        <fmt:formatNumber value="${cartTotal}" type="number" minFractionDigits="2"
                                            maxFractionDigits="2" />
                                    </span>
                                </div>
                                <div class="summary-row">
                                    <span>Delivery Fee</span>
                                    <span style="color:var(--green); font-weight:600;">FREE</span>
                                </div>
                                <div class="summary-row total">
                                    <span>Total</span>
                                    <span class="amount">$
                                        <fmt:formatNumber value="${cartTotal}" type="number" minFractionDigits="2"
                                            maxFractionDigits="2" />
                                    </span>
                                </div>
                            </div>

                            <div class="cart-actions">
                                <a href="checkout" class="btn btn-primary">🚀 Proceed to Checkout</a>
                                <a href="menu" class="btn btn-outline">← Continue Shopping</a>
                                <a href="cart?action=clear" class="btn btn-danger">🗑️ Clear Cart</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <div class="emoji">🛒</div>
                                <h3>Your cart is empty</h3>
                                <p>Looks like you haven't added anything yet. Browse our menu to find something
                                    delicious!</p>
                                <a href="menu" class="btn btn-primary">🍔 Browse Menu</a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </body>

            </html>