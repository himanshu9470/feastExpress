<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>${menuItem.name} — FeastExpress</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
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
                }

                .container {
                    max-width: 900px;
                    margin: 0 auto;
                    padding: 2rem;
                }

                .back-link {
                    display: inline-block;
                    margin-bottom: 1.5rem;
                    color: var(--primary);
                    text-decoration: none;
                    font-weight: 600;
                    font-size: 0.9rem;
                }

                .back-link:hover {
                    text-decoration: underline;
                }

                .detail-card {
                    background: var(--white);
                    border-radius: 20px;
                    overflow: hidden;
                    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
                }

                .detail-img {
                    width: 100%;
                    height: 320px;
                    object-fit: cover;
                    background: var(--gray-100);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 6rem;
                }

                .detail-body {
                    padding: 2rem;
                }

                .detail-body h1 {
                    font-size: 1.8rem;
                    font-weight: 800;
                    color: var(--dark);
                    margin-bottom: 0.5rem;
                }

                .detail-meta {
                    display: flex;
                    gap: 0.8rem;
                    align-items: center;
                    margin-bottom: 1rem;
                    flex-wrap: wrap;
                }

                .badge {
                    display: inline-block;
                    padding: 4px 12px;
                    border-radius: 20px;
                    font-size: 0.8rem;
                    font-weight: 600;
                }

                .badge-cat {
                    background: rgba(255, 107, 53, 0.1);
                    color: var(--primary);
                }

                .badge-veg {
                    background: rgba(76, 175, 80, 0.12);
                    color: #2E7D32;
                }

                .badge-time {
                    background: rgba(0, 78, 137, 0.08);
                    color: #004E89;
                }

                .detail-desc {
                    font-size: 1rem;
                    color: var(--gray-600);
                    line-height: 1.7;
                    margin-bottom: 1.5rem;
                }

                .detail-footer {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    flex-wrap: wrap;
                    gap: 1rem;
                }

                .price {
                    font-size: 2rem;
                    font-weight: 900;
                    color: var(--primary);
                }

                .btn {
                    display: inline-flex;
                    align-items: center;
                    gap: 8px;
                    padding: 0.8rem 2rem;
                    border: none;
                    border-radius: 12px;
                    font-size: 1rem;
                    font-weight: 700;
                    cursor: pointer;
                    font-family: inherit;
                    background: linear-gradient(135deg, var(--primary), var(--primary-dark));
                    color: var(--white);
                    text-decoration: none;
                    box-shadow: 0 4px 15px rgba(255, 107, 53, 0.3);
                    transition: all 0.3s;
                }

                .btn:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 25px rgba(255, 107, 53, 0.4);
                }
            </style>
        </head>

        <body>
            <nav class="navbar">
                <div class="nav-inner">
                    <a href="home.jsp" class="logo">🍽️ Feast<span>Express</span></a>
                    <div class="nav-links">
                        <a href="menu.jsp">Menu</a>
                        <a href="restaurants.jsp">Restaurants</a>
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

            <div class="container">
                <a href="menu.jsp" class="back-link">← Back to Menu</a>

                <c:if test="${not empty menuItem}">
                    <div class="detail-card">
                        <div class="detail-img">
                            <c:choose>
                                <c:when test="${not empty menuItem.imageUrl}">
                                    <img src="${menuItem.imageUrl}" alt="${menuItem.name}"
                                        style="width:100%;height:100%;object-fit:cover;">
                                </c:when>
                                <c:otherwise>🍽️</c:otherwise>
                            </c:choose>
                        </div>
                        <div class="detail-body">
                            <h1>${menuItem.name}</h1>
                            <div class="detail-meta">
                                <span class="badge badge-cat">${menuItem.category}</span>
                                <c:if test="${menuItem.vegetarian}">
                                    <span class="badge badge-veg">🌿 Vegetarian</span>
                                </c:if>
                                <c:if test="${menuItem.preparationTime > 0}">
                                    <span class="badge badge-time">⏱️ ${menuItem.preparationTime} min</span>
                                </c:if>
                            </div>
                            <p class="detail-desc">${menuItem.description}</p>
                            <div class="detail-footer">
                                <span class="price">$${menuItem.price}</span>
                                <c:if test="${not empty sessionScope.user}">
                                    <a href="#" class="btn">🛒 Add to Cart</a>
                                </c:if>
                                <c:if test="${empty sessionScope.user}">
                                    <a href="login.jsp" class="btn">Sign In to Order</a>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </c:if>
            </div>
        </body>

        </html>