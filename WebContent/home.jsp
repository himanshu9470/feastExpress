<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>FeastExpress — Delicious Food, Delivered Fast</title>
            <meta name="description"
                content="Order delicious food from the best restaurants near you. Fast delivery, great prices, and amazing flavors — all at your fingertips.">
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
                rel="stylesheet">
            <style>
                :root {
                    --primary: #FF6B35;
                    --primary-dark: #E85D26;
                    --primary-light: #FF8F65;
                    --secondary: #004E89;
                    --accent: #FFC857;
                    --dark: #1A1A2E;
                    --dark-light: #16213E;
                    --gray-50: #F8F9FA;
                    --gray-100: #F1F3F5;
                    --gray-200: #E9ECEF;
                    --gray-400: #ADB5BD;
                    --gray-600: #6C757D;
                    --gray-800: #343A40;
                    --white: #FFFFFF;
                    --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.08);
                    --shadow-md: 0 4px 14px rgba(0, 0, 0, 0.1);
                    --shadow-lg: 0 10px 40px rgba(0, 0, 0, 0.12);
                    --shadow-xl: 0 20px 60px rgba(0, 0, 0, 0.15);
                    --radius: 12px;
                    --radius-lg: 20px;
                }

                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

                body {
                    font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
                    color: var(--gray-800);
                    background: var(--white);
                    overflow-x: hidden;
                    -webkit-font-smoothing: antialiased;
                }

                /* ═══════ NAVBAR ═══════ */
                .navbar {
                    position: fixed;
                    top: 0;
                    left: 0;
                    right: 0;
                    z-index: 1000;
                    background: rgba(255, 255, 255, 0.92);
                    backdrop-filter: blur(20px) saturate(180%);
                    -webkit-backdrop-filter: blur(20px) saturate(180%);
                    border-bottom: 1px solid rgba(0, 0, 0, 0.06);
                    transition: all 0.3s ease;
                }

                .navbar.scrolled {
                    box-shadow: var(--shadow-md);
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
                    font-size: 1.6rem;
                    font-weight: 800;
                    text-decoration: none;
                    color: var(--primary);
                    display: flex;
                    align-items: center;
                    gap: 0.4rem;
                }

                .logo span {
                    color: var(--dark);
                }

                .nav-links {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .nav-links a {
                    color: var(--gray-600);
                    text-decoration: none;
                    font-weight: 500;
                    padding: 0.55rem 1.2rem;
                    border-radius: 10px;
                    font-size: 0.92rem;
                    transition: all 0.25s ease;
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

                .nav-links .btn-nav:hover {
                    background: var(--primary-dark);
                    transform: translateY(-1px);
                    box-shadow: 0 4px 12px rgba(255, 107, 53, 0.35);
                }

                .user-greeting {
                    color: var(--gray-800);
                    font-weight: 600;
                    font-size: 0.92rem;
                    display: flex;
                    align-items: center;
                    gap: 6px;
                }

                /* ═══════ HERO ═══════ */
                .hero {
                    min-height: 100vh;
                    display: flex;
                    align-items: center;
                    background: linear-gradient(135deg, #FFF5F0 0%, #FFF0E6 40%, #FFFBF5 100%);
                    position: relative;
                    overflow: hidden;
                    padding-top: 80px;
                }

                .hero::before {
                    content: '';
                    position: absolute;
                    width: 500px;
                    height: 500px;
                    border-radius: 50%;
                    background: radial-gradient(circle, rgba(255, 107, 53, 0.12) 0%, transparent 70%);
                    top: -100px;
                    right: -100px;
                }

                .hero::after {
                    content: '';
                    position: absolute;
                    width: 300px;
                    height: 300px;
                    border-radius: 50%;
                    background: radial-gradient(circle, rgba(255, 200, 87, 0.15) 0%, transparent 70%);
                    bottom: 50px;
                    left: -50px;
                }

                .hero-inner {
                    max-width: 1200px;
                    margin: 0 auto;
                    padding: 2rem;
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 4rem;
                    align-items: center;
                    position: relative;
                    z-index: 1;
                }

                .hero-text h1 {
                    font-size: 3.8rem;
                    font-weight: 900;
                    line-height: 1.1;
                    color: var(--dark);
                    margin-bottom: 1.2rem;
                }

                .hero-text h1 .highlight {
                    background: linear-gradient(135deg, var(--primary), #FF3D00);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                .hero-text p {
                    font-size: 1.15rem;
                    color: var(--gray-600);
                    line-height: 1.7;
                    margin-bottom: 2rem;
                    max-width: 480px;
                }

                .hero-actions {
                    display: flex;
                    gap: 1rem;
                    flex-wrap: wrap;
                }

                .btn {
                    display: inline-flex;
                    align-items: center;
                    gap: 8px;
                    padding: 0.9rem 2rem;
                    font-size: 1rem;
                    font-weight: 600;
                    border: none;
                    border-radius: 12px;
                    cursor: pointer;
                    text-decoration: none;
                    transition: all 0.3s ease;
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

                .hero-stats {
                    display: flex;
                    gap: 2.5rem;
                    margin-top: 2.5rem;
                }

                .stat-item .stat-number {
                    font-size: 1.6rem;
                    font-weight: 800;
                    color: var(--dark);
                }

                .stat-item .stat-label {
                    font-size: 0.82rem;
                    color: var(--gray-600);
                    margin-top: 2px;
                }

                .hero-visual {
                    position: relative;
                    display: flex;
                    justify-content: center;
                    align-items: center;
                }

                .hero-food-grid {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 20px;
                    max-width: 460px;
                    width: 100%;
                }

                .food-card-hero {
                    background: var(--white);
                    border-radius: var(--radius-lg);
                    padding: 1.5rem 1.2rem;
                    box-shadow: var(--shadow-lg);
                    transition: all 0.3s ease;
                    text-align: center;
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    justify-content: center;
                }

                .food-card-hero:hover {
                    transform: translateY(-6px);
                    box-shadow: var(--shadow-xl);
                }

                .food-emoji {
                    font-size: 3rem;
                    margin-bottom: 0.5rem;
                }

                .food-card-hero h4 {
                    font-size: 0.95rem;
                    font-weight: 700;
                    color: var(--dark);
                }

                .food-card-hero p {
                    font-size: 0.8rem;
                    color: var(--gray-600);
                    margin-top: 4px;
                }

                .food-price {
                    display: inline-block;
                    margin-top: 10px;
                    background: rgba(255, 107, 53, 0.1);
                    color: var(--primary);
                    font-weight: 700;
                    font-size: 0.85rem;
                    padding: 5px 14px;
                    border-radius: 20px;
                }

                /* ═══════ HOW IT WORKS ═══════ */
                .section {
                    padding: 5rem 2rem;
                }

                .section-header {
                    text-align: center;
                    max-width: 600px;
                    margin: 0 auto 3.5rem;
                }

                .section-header .badge {
                    display: inline-block;
                    padding: 6px 16px;
                    border-radius: 20px;
                    background: rgba(255, 107, 53, 0.1);
                    color: var(--primary);
                    font-size: 0.82rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    letter-spacing: 1px;
                    margin-bottom: 1rem;
                }

                .section-header h2 {
                    font-size: 2.4rem;
                    font-weight: 800;
                    color: var(--dark);
                    line-height: 1.2;
                    margin-bottom: 0.8rem;
                }

                .section-header p {
                    color: var(--gray-600);
                    font-size: 1.05rem;
                }

                .how-it-works {
                    background: var(--gray-50);
                }

                .steps-grid {
                    max-width: 1000px;
                    margin: 0 auto;
                    display: grid;
                    grid-template-columns: repeat(3, 1fr);
                    gap: 2rem;
                }

                .step-card {
                    text-align: center;
                    padding: 2.5rem 1.5rem;
                    background: var(--white);
                    border-radius: var(--radius-lg);
                    box-shadow: var(--shadow-sm);
                    transition: all 0.3s ease;
                    position: relative;
                }

                .step-card:hover {
                    transform: translateY(-6px);
                    box-shadow: var(--shadow-lg);
                }

                .step-icon {
                    width: 70px;
                    height: 70px;
                    border-radius: 18px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.8rem;
                    margin: 0 auto 1.2rem;
                }

                .step-card:nth-child(1) .step-icon {
                    background: rgba(255, 107, 53, 0.12);
                }

                .step-card:nth-child(2) .step-icon {
                    background: rgba(0, 78, 137, 0.1);
                }

                .step-card:nth-child(3) .step-icon {
                    background: rgba(76, 175, 80, 0.1);
                }

                .step-number {
                    position: absolute;
                    top: 16px;
                    right: 20px;
                    font-size: 3rem;
                    font-weight: 900;
                    color: rgba(0, 0, 0, 0.04);
                }

                .step-card h3 {
                    font-size: 1.15rem;
                    font-weight: 700;
                    margin-bottom: 0.6rem;
                    color: var(--dark);
                }

                .step-card p {
                    font-size: 0.9rem;
                    color: var(--gray-600);
                    line-height: 1.6;
                }

                /* ═══════ CATEGORIES ═══════ */
                .categories-grid {
                    max-width: 1200px;
                    margin: 0 auto;
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
                    gap: 1.2rem;
                }

                .category-card {
                    text-align: center;
                    padding: 1.8rem 1rem;
                    background: var(--white);
                    border-radius: var(--radius);
                    border: 2px solid var(--gray-100);
                    cursor: pointer;
                    transition: all 0.3s ease;
                    text-decoration: none;
                    color: inherit;
                }

                .category-card:hover {
                    border-color: var(--primary);
                    transform: translateY(-4px);
                    box-shadow: var(--shadow-md);
                }

                .category-emoji {
                    font-size: 2.5rem;
                    margin-bottom: 0.6rem;
                }

                .category-card h4 {
                    font-size: 0.92rem;
                    font-weight: 600;
                    color: var(--dark);
                }

                /* ═══════ CTA ═══════ */
                .cta-section {
                    background: linear-gradient(135deg, var(--dark) 0%, var(--dark-light) 100%);
                    text-align: center;
                    padding: 5rem 2rem;
                }

                .cta-section h2 {
                    font-size: 2.4rem;
                    font-weight: 800;
                    color: var(--white);
                    margin-bottom: 1rem;
                }

                .cta-section p {
                    color: rgba(255, 255, 255, 0.7);
                    font-size: 1.1rem;
                    margin-bottom: 2rem;
                    max-width: 500px;
                    margin-left: auto;
                    margin-right: auto;
                }

                .cta-section .btn-primary {
                    background: linear-gradient(135deg, var(--primary), #FF3D00);
                    font-size: 1.1rem;
                    padding: 1rem 2.5rem;
                }

                /* ═══════ FOOTER ═══════ */
                footer {
                    background: var(--dark);
                    color: rgba(255, 255, 255, 0.6);
                    padding: 3rem 2rem 1.5rem;
                }

                .footer-inner {
                    max-width: 1200px;
                    margin: 0 auto;
                    display: grid;
                    grid-template-columns: 2fr 1fr 1fr 1fr;
                    gap: 2rem;
                }

                .footer-brand .logo {
                    color: var(--primary);
                    margin-bottom: 0.8rem;
                    display: inline-flex;
                }

                .footer-brand .logo span {
                    color: var(--white);
                }

                .footer-brand p {
                    font-size: 0.88rem;
                    line-height: 1.6;
                    max-width: 280px;
                }

                .footer-col h4 {
                    color: var(--white);
                    font-size: 0.95rem;
                    font-weight: 700;
                    margin-bottom: 1rem;
                }

                .footer-col a {
                    display: block;
                    color: rgba(255, 255, 255, 0.6);
                    text-decoration: none;
                    font-size: 0.88rem;
                    margin-bottom: 0.6rem;
                    transition: color 0.2s;
                }

                .footer-col a:hover {
                    color: var(--primary);
                }

                .footer-bottom {
                    max-width: 1200px;
                    margin: 2rem auto 0;
                    padding-top: 1.5rem;
                    border-top: 1px solid rgba(255, 255, 255, 0.08);
                    text-align: center;
                    font-size: 0.82rem;
                }

                /* ═══════ ANIMATIONS ═══════ */
                @keyframes fadeInUp {
                    from {
                        opacity: 0;
                        transform: translateY(30px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .fade-in {
                    animation: fadeInUp 0.7s ease forwards;
                }

                .delay-1 {
                    animation-delay: 0.15s;
                    opacity: 0;
                }

                .delay-2 {
                    animation-delay: 0.3s;
                    opacity: 0;
                }

                .delay-3 {
                    animation-delay: 0.45s;
                    opacity: 0;
                }

                .delay-4 {
                    animation-delay: 0.6s;
                    opacity: 0;
                }

                /* ═══════ RESPONSIVE ═══════ */
                @media (max-width: 900px) {
                    .hero-inner {
                        grid-template-columns: 1fr;
                        text-align: center;
                        gap: 2rem;
                    }

                    .hero-text {
                        align-items: center;
                    }

                    .hero-text h1 {
                        font-size: 2.6rem;
                        text-align: center;
                    }

                    .hero-text p {
                        margin-left: auto;
                        margin-right: auto;
                    }

                    .hero-actions {
                        justify-content: center;
                    }

                    .hero-stats {
                        justify-content: center;
                    }

                    .hero-food-grid {
                        max-width: 380px;
                        margin: 0 auto;
                    }

                    .steps-grid {
                        grid-template-columns: 1fr;
                        max-width: 400px;
                    }

                    .footer-inner {
                        grid-template-columns: 1fr 1fr;
                    }
                }

                @media (max-width: 600px) {
                    .hero-text h1 {
                        font-size: 2rem;
                    }

                    .hero-food-grid {
                        grid-template-columns: 1fr 1fr;
                        max-width: 320px;
                    }

                    .hero-stats {
                        flex-direction: column;
                        gap: 1rem;
                    }

                    .categories-grid {
                        grid-template-columns: repeat(3, 1fr);
                    }

                    .footer-inner {
                        grid-template-columns: 1fr;
                    }

                    .nav-links a:not(.btn-nav) {
                        display: none;
                    }
                }
            </style>
        </head>

        <body>

            <!-- NAVBAR -->
            <nav class="navbar" id="navbar">
                <div class="nav-inner">
                    <a href="home.jsp" class="logo">🍽️ Feast<span>Express</span></a>
                    <div class="nav-links">
                        <c:choose>
                            <c:when test="${not empty sessionScope.user}">
                                <span class="user-greeting">👋 Hello, ${sessionScope.userNameDisplay}</span>
                                <a href="home.jsp">🏠 Home</a>
                                <a href="menu">Menu</a>
                                <a href="restaurants">Restaurants</a>
                                <a href="cart">🛒 Cart</a>
                                <a href="profile">👤 Profile</a>
                                <a href="logout" class="btn-nav">Logout</a>
                            </c:when>
                            <c:otherwise>
                                <a href="menu">Menu</a>
                                <a href="restaurants">Restaurants</a>
                                <a href="cart">🛒 Cart</a>
                                <a href="login.jsp">Login</a>
                                <a href="register.jsp" class="btn-nav">Sign Up Free</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </nav>

            <!-- HERO -->
            <section class="hero">
                <div class="hero-inner">
                    <div class="hero-text fade-in">
                        <h1>Your Favorite Food,<br><span class="highlight">Delivered Fast</span></h1>
                        <p>Order from the best local restaurants with easy, on-demand delivery. Fresh meals at your
                            doorstep in minutes.</p>
                        <div class="hero-actions">
                            <a href="menu" class="btn btn-primary">🍔 Browse Menu</a>
                            <a href="restaurants" class="btn btn-outline">View Restaurants →</a>
                        </div>
                        <div class="hero-stats">
                            <div class="stat-item">
                                <div class="stat-number">50+</div>
                                <div class="stat-label">Restaurants</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">500+</div>
                                <div class="stat-label">Menu Items</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">30min</div>
                                <div class="stat-label">Avg. Delivery</div>
                            </div>
                        </div>
                    </div>

                    <div class="hero-visual fade-in delay-2">
                        <div class="hero-food-grid">
                            <div class="food-card-hero">
                                <div class="food-emoji">🍕</div>
                                <h4>Margherita Pizza</h4>
                                <p>Fresh & cheesy</p>
                                <div class="food-price">$12.99</div>
                            </div>
                            <div class="food-card-hero">
                                <div class="food-emoji">🍜</div>
                                <h4>Ramen Bowl</h4>
                                <p>Rich & savory</p>
                                <div class="food-price">$14.50</div>
                            </div>
                            <div class="food-card-hero">
                                <div class="food-emoji">🥗</div>
                                <h4>Caesar Salad</h4>
                                <p>Crisp & healthy</p>
                                <div class="food-price">$9.99</div>
                            </div>
                            <div class="food-card-hero">
                                <div class="food-emoji">🍔</div>
                                <h4>Classic Burger</h4>
                                <p>Juicy & loaded</p>
                                <div class="food-price">$11.99</div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- HOW IT WORKS -->
            <section class="section how-it-works">
                <div class="section-header fade-in">
                    <span class="badge">How It Works</span>
                    <h2>Ordering Made Simple</h2>
                    <p>Get your food in just three easy steps</p>
                </div>
                <div class="steps-grid">
                    <div class="step-card fade-in delay-1">
                        <span class="step-number">01</span>
                        <div class="step-icon">📍</div>
                        <h3>Choose Restaurant</h3>
                        <p>Browse our curated list of the best local restaurants and pick your favorite.</p>
                    </div>
                    <div class="step-card fade-in delay-2">
                        <span class="step-number">02</span>
                        <div class="step-icon">🛒</div>
                        <h3>Select Your Meal</h3>
                        <p>Explore menus, customize your order, and add items to your cart.</p>
                    </div>
                    <div class="step-card fade-in delay-3">
                        <span class="step-number">03</span>
                        <div class="step-icon">🚀</div>
                        <h3>Fast Delivery</h3>
                        <p>Sit back and relax while we deliver your meal hot and fresh to your door.</p>
                    </div>
                </div>
            </section>

            <!-- FOOD CATEGORIES -->
            <section class="section">
                <div class="section-header fade-in">
                    <span class="badge">Categories</span>
                    <h2>What Are You Craving?</h2>
                    <p>Explore by cuisine type and find something you'll love</p>
                </div>
                <div class="categories-grid">
                    <a href="menu" class="category-card fade-in delay-1">
                        <div class="category-emoji">🍕</div>
                        <h4>Pizza</h4>
                    </a>
                    <a href="menu" class="category-card fade-in delay-1">
                        <div class="category-emoji">🍔</div>
                        <h4>Burgers</h4>
                    </a>
                    <a href="menu" class="category-card fade-in delay-2">
                        <div class="category-emoji">🍜</div>
                        <h4>Asian</h4>
                    </a>
                    <a href="menu" class="category-card fade-in delay-2">
                        <div class="category-emoji">🥗</div>
                        <h4>Healthy</h4>
                    </a>
                    <a href="menu" class="category-card fade-in delay-3">
                        <div class="category-emoji">🌮</div>
                        <h4>Mexican</h4>
                    </a>
                    <a href="menu" class="category-card fade-in delay-3">
                        <div class="category-emoji">🍰</div>
                        <h4>Desserts</h4>
                    </a>
                    <a href="menu" class="category-card fade-in delay-4">
                        <div class="category-emoji">☕</div>
                        <h4>Beverages</h4>
                    </a>
                </div>
            </section>

            <!-- CTA -->
            <section class="cta-section">
                <h2 class="fade-in">Ready to Order?</h2>
                <p class="fade-in delay-1">Join thousands of food lovers who trust FeastExpress for their daily meals.
                </p>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <a href="menu" class="btn btn-primary fade-in delay-2">🍽️ Order Now</a>
                    </c:when>
                    <c:otherwise>
                        <a href="register.jsp" class="btn btn-primary fade-in delay-2">🚀 Get Started — It's Free</a>
                    </c:otherwise>
                </c:choose>
            </section>

            <!-- FOOTER -->
            <footer>
                <div class="footer-inner">
                    <div class="footer-brand">
                        <a href="home.jsp" class="logo">🍽️ Feast<span>Express</span></a>
                        <p>Delivering happiness, one meal at a time. Fresh, fast, and always delicious.</p>
                    </div>
                    <div class="footer-col">
                        <h4>Explore</h4>
                        <a href="menu.jsp">Menu</a>
                        <a href="restaurants">Restaurants</a>
                    </div>
                    <div class="footer-col">
                        <h4>Account</h4>
                        <a href="login.jsp">Login</a>
                        <a href="register.jsp">Register</a>
                    </div>
                    <div class="footer-col">
                        <h4>Support</h4>
                        <a href="helpCenter.jsp">Help Center</a>
                        <a href="contactUs.jsp">Contact Us</a>
                    </div>
                </div>
                <div class="footer-bottom">
                    <p>&copy; 2026 FeastExpress. All rights reserved.</p>
                </div>
            </footer>

            <script>
                // Navbar scroll effect
                window.addEventListener('scroll', function () {
                    var nav = document.getElementById('navbar');
                    if (window.scrollY > 50) { nav.classList.add('scrolled'); }
                    else { nav.classList.remove('scrolled'); }
                });

                // Intersection Observer for scroll animations
                var observer = new IntersectionObserver(function (entries) {
                    entries.forEach(function (entry) {
                        if (entry.isIntersecting) {
                            entry.target.style.animationPlayState = 'running';
                        }
                    });
                }, { threshold: 0.15 });

                document.querySelectorAll('.fade-in').forEach(function (el) {
                    el.style.animationPlayState = 'paused';
                    observer.observe(el);
                });
                // Auto-play hero animations
                document.querySelectorAll('.hero .fade-in').forEach(function (el) {
                    el.style.animationPlayState = 'running';
                });
            </script>
        </body>

        </html>