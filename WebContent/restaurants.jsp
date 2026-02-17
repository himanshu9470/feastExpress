<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Restaurants — FeastExpress</title>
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
                    max-width: 1200px;
                    margin: 0 auto;
                    padding: 2rem;
                }

                .grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
                    gap: 1.5rem;
                }

                .card {
                    background: var(--white);
                    border-radius: var(--radius-lg);
                    overflow: hidden;
                    box-shadow: var(--shadow-sm);
                    transition: all 0.3s ease;
                    text-decoration: none;
                    color: inherit;
                    display: block;
                }

                .card:hover {
                    transform: translateY(-4px);
                    box-shadow: var(--shadow-lg);
                }

                .card-img {
                    width: 100%;
                    height: 180px;
                    object-fit: cover;
                    background: var(--gray-100);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 4rem;
                }

                .card-body {
                    padding: 1.4rem;
                }

                .card-body h3 {
                    font-size: 1.15rem;
                    font-weight: 700;
                    color: var(--dark);
                    margin-bottom: 0.4rem;
                }

                .card-meta {
                    display: flex;
                    gap: 1rem;
                    align-items: center;
                    margin-bottom: 0.5rem;
                }

                .badge {
                    display: inline-block;
                    padding: 3px 10px;
                    border-radius: 20px;
                    font-size: 0.78rem;
                    font-weight: 600;
                    background: rgba(255, 107, 53, 0.1);
                    color: var(--primary);
                }

                .rating {
                    font-size: 0.85rem;
                    color: var(--gray-600);
                }

                .card-body p {
                    font-size: 0.88rem;
                    color: var(--gray-600);
                    line-height: 1.5;
                }

                .empty-state {
                    text-align: center;
                    padding: 4rem 2rem;
                    color: var(--gray-400);
                }

                .empty-state .emoji {
                    font-size: 4rem;
                    margin-bottom: 1rem;
                }

                .empty-state h3 {
                    font-weight: 700;
                    color: var(--gray-600);
                    margin-bottom: 0.5rem;
                }

                @media (max-width: 600px) {
                    .grid {
                        grid-template-columns: 1fr;
                    }

                    .nav-links a:not(.btn-nav):not(.active) {
                        display: none;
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
                        <a href="restaurants" class="active">Restaurants</a>
                        <a href="cart">🛒 Cart</a>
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
                <h1>🏪 Our Restaurants</h1>
                <p>Explore the best local restaurants and discover new flavors</p>
            </div>

            <div class="container">
                <c:choose>
                    <c:when test="${not empty restaurants}">
                        <div class="grid">
                            <c:forEach var="restaurant" items="${restaurants}">
                                <a href="menu?action=byRestaurant&restaurantId=${restaurant.restaurantId}" class="card">
                                    <div class="card-img">
                                        <c:choose>
                                            <c:when test="${not empty restaurant.imageUrl}">
                                                <img src="${restaurant.imageUrl}" alt="${restaurant.name}"
                                                    style="width:100%;height:100%;object-fit:cover;">
                                            </c:when>
                                            <c:otherwise>🏪</c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="card-body">
                                        <h3>${restaurant.name}</h3>
                                        <div class="card-meta">
                                            <span class="badge">${restaurant.cuisineType}</span>
                                            <span class="rating">⭐ ${restaurant.rating}</span>
                                        </div>
                                        <p>${restaurant.description}</p>
                                    </div>
                                </a>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <div class="emoji">🏪</div>
                            <h3>No restaurants found</h3>
                            <p>Check back soon — we're always adding new restaurants!</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </body>

        </html>