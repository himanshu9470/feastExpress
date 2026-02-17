<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Admin Dashboard — FeastExpress</title>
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
                    --green: #2E7D32;
                    --blue: #1565C0;
                    --purple: #6A1B9A;
                }

                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

                body {
                    font-family: 'Inter', sans-serif;
                    background: var(--gray-50);
                    color: var(--gray-800);
                }

                .sidebar {
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 250px;
                    height: 100vh;
                    background: var(--dark);
                    color: var(--white);
                    padding: 1.5rem;
                    display: flex;
                    flex-direction: column;
                }

                .sidebar .logo {
                    font-size: 1.3rem;
                    font-weight: 800;
                    color: var(--primary);
                    margin-bottom: 2rem;
                    text-decoration: none;
                }

                .sidebar .logo span {
                    color: var(--white);
                }

                .sidebar nav {
                    display: flex;
                    flex-direction: column;
                    gap: 0.3rem;
                    flex: 1;
                }

                .sidebar nav a {
                    color: rgba(255, 255, 255, 0.6);
                    text-decoration: none;
                    padding: 0.7rem 1rem;
                    border-radius: 10px;
                    font-weight: 500;
                    font-size: 0.9rem;
                    transition: all 0.2s;
                }

                .sidebar nav a:hover,
                .sidebar nav a.active {
                    color: var(--white);
                    background: rgba(255, 107, 53, 0.15);
                }

                .sidebar nav a.active {
                    color: var(--primary);
                    font-weight: 700;
                }

                .sidebar .logout {
                    margin-top: auto;
                    color: rgba(255, 255, 255, 0.4);
                    text-decoration: none;
                    font-size: 0.85rem;
                    padding: 0.7rem 1rem;
                    border-radius: 10px;
                }

                .sidebar .logout:hover {
                    color: #E74C3C;
                    background: rgba(231, 76, 60, 0.1);
                }

                .main {
                    margin-left: 250px;
                    padding: 2rem;
                }

                .page-title {
                    font-size: 1.6rem;
                    font-weight: 800;
                    color: var(--dark);
                    margin-bottom: 0.3rem;
                }

                .page-subtitle {
                    color: var(--gray-600);
                    font-size: 0.95rem;
                    margin-bottom: 2rem;
                }

                .stats-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                    gap: 1.2rem;
                    margin-bottom: 2rem;
                }

                .stat-card {
                    background: var(--white);
                    border-radius: 16px;
                    padding: 1.5rem;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
                    transition: all 0.3s;
                }

                .stat-card:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
                }

                .stat-icon {
                    font-size: 2rem;
                    margin-bottom: 0.5rem;
                }

                .stat-value {
                    font-size: 2rem;
                    font-weight: 900;
                    color: var(--dark);
                }

                .stat-label {
                    font-size: 0.85rem;
                    color: var(--gray-600);
                    font-weight: 500;
                    margin-top: 0.2rem;
                }

                .stat-card.orange .stat-value {
                    color: var(--primary);
                }

                .stat-card.green .stat-value {
                    color: var(--green);
                }

                .stat-card.blue .stat-value {
                    color: var(--blue);
                }

                .quick-actions {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
                    gap: 1.2rem;
                }

                .action-card {
                    background: var(--white);
                    border-radius: 16px;
                    padding: 1.8rem;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
                    text-decoration: none;
                    color: inherit;
                    transition: all 0.3s;
                    border: 2px solid transparent;
                }

                .action-card:hover {
                    border-color: var(--primary);
                    transform: translateY(-3px);
                    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
                }

                .action-card h3 {
                    font-size: 1.05rem;
                    font-weight: 700;
                    color: var(--dark);
                    margin-bottom: 0.4rem;
                }

                .action-card p {
                    font-size: 0.85rem;
                    color: var(--gray-600);
                    line-height: 1.5;
                }

                .action-icon {
                    font-size: 1.8rem;
                    margin-bottom: 0.8rem;
                }

                @media (max-width: 768px) {
                    .sidebar {
                        width: 70px;
                        padding: 1rem 0.5rem;
                    }

                    .sidebar .logo span,
                    .sidebar nav a span,
                    .sidebar .logout span {
                        display: none;
                    }

                    .main {
                        margin-left: 70px;
                    }
                }
            </style>
        </head>

        <body>
            <div class="sidebar">
                <a href="admin?action=dashboard" class="logo">🍽️ Feast<span>Express</span></a>
                <nav>
                    <a href="admin?action=dashboard" class="active">📊 <span>Dashboard</span></a>
                    <a href="admin?action=manageRestaurants">🏪 <span>Restaurants</span></a>
                    <a href="admin?action=manageMenu">🍽️ <span>Menu Items</span></a>
                    <a href="admin?action=manageOrders">📦 <span>Orders</span></a>
                    <a href="admin?action=manageUsers">👥 <span>Users</span></a>
                </nav>
                <a href="home.jsp" class="logout">🏠 <span>Back to Site</span></a>
                <a href="logout" class="logout">🚪 <span>Logout</span></a>
            </div>

            <div class="main">
                <h1 class="page-title">Admin Dashboard</h1>
                <p class="page-subtitle">Welcome back, ${sessionScope.userNameDisplay}! Here's an overview of your
                    platform.</p>

                <div class="stats-grid">
                    <div class="stat-card orange">
                        <div class="stat-icon">🏪</div>
                        <div class="stat-value">${totalRestaurants}</div>
                        <div class="stat-label">Total Restaurants</div>
                    </div>
                    <div class="stat-card green">
                        <div class="stat-icon">🍽️</div>
                        <div class="stat-value">${totalMenuItems}</div>
                        <div class="stat-label">Menu Items</div>
                    </div>
                    <div class="stat-card blue">
                        <div class="stat-icon">👥</div>
                        <div class="stat-value">${totalUsers}</div>
                        <div class="stat-label">Registered Users</div>
                    </div>
                    <div class="stat-card" style="border-left: 3px solid var(--purple);">
                        <div class="stat-icon">📦</div>
                        <div class="stat-value">${totalOrders}</div>
                        <div class="stat-label">Total Orders</div>
                    </div>
                </div>

                <h2 style="font-size:1.15rem; font-weight:700; color:var(--dark); margin-bottom:1rem;">Quick Actions
                </h2>
                <div class="quick-actions">
                    <a href="admin?action=manageRestaurants" class="action-card">
                        <div class="action-icon">🏪</div>
                        <h3>Manage Restaurants</h3>
                        <p>Add, edit, or remove restaurants from the platform</p>
                    </a>
                    <a href="admin?action=manageMenu" class="action-card">
                        <div class="action-icon">🍽️</div>
                        <h3>Manage Menu Items</h3>
                        <p>Create and update menu items across all restaurants</p>
                    </a>
                    <a href="admin?action=manageUsers" class="action-card">
                        <div class="action-icon">👥</div>
                        <h3>Manage Users</h3>
                        <p>View registered users and manage accounts</p>
                    </a>
                    <a href="admin?action=manageOrders" class="action-card">
                        <div class="action-icon">📦</div>
                        <h3>Manage Orders</h3>
                        <p>View all orders, update status, mark as delivered or cancel</p>
                    </a>
                </div>
            </div>
        </body>

        </html>