<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>My Profile - FeastExpress</title>
                <link
                    href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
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
                        --gray-300: #DEE2E6;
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

                    /* ── Navbar ── */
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

                    /* ── Page Header ── */
                    .page-header {
                        background: linear-gradient(135deg, #FFF5F0, #FFFBF5);
                        padding: 2.5rem 2rem 2rem;
                        text-align: center;
                    }

                    .page-header h1 {
                        font-size: 2.2rem;
                        font-weight: 800;
                        color: var(--dark);
                        margin-bottom: 0.4rem;
                    }

                    .page-header p {
                        color: var(--gray-600);
                        font-size: 1.05rem;
                    }

                    /* ── Layout ── */
                    .profile-container {
                        max-width: 1100px;
                        margin: 2rem auto;
                        padding: 0 1.5rem;
                        display: grid;
                        grid-template-columns: 280px 1fr;
                        gap: 2rem;
                    }

                    /* ── Sidebar ── */
                    .sidebar {
                        background: var(--white);
                        border-radius: var(--radius-lg);
                        box-shadow: var(--shadow-md);
                        padding: 2rem;
                        text-align: center;
                        position: sticky;
                        top: 90px;
                        height: fit-content;
                    }

                    .avatar-wrapper {
                        position: relative;
                        width: 120px;
                        height: 120px;
                        margin: 0 auto 1rem;
                    }

                    .avatar {
                        width: 120px;
                        height: 120px;
                        border-radius: 50%;
                        object-fit: cover;
                        border: 3px solid rgba(255, 107, 53, 0.3);
                        box-shadow: 0 4px 15px rgba(255, 107, 53, 0.15);
                    }

                    .avatar-placeholder {
                        width: 120px;
                        height: 120px;
                        border-radius: 50%;
                        background: linear-gradient(135deg, var(--primary), var(--primary-light));
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 2.8rem;
                        font-weight: 700;
                        color: var(--white);
                    }

                    .avatar-upload-btn {
                        position: absolute;
                        bottom: 4px;
                        right: 4px;
                        width: 34px;
                        height: 34px;
                        border-radius: 50%;
                        background: var(--primary);
                        border: 2px solid var(--white);
                        color: var(--white);
                        font-size: 0.9rem;
                        cursor: pointer;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        transition: transform 0.2s;
                        box-shadow: var(--shadow-sm);
                    }

                    .avatar-upload-btn:hover {
                        transform: scale(1.1);
                    }

                    .sidebar h2 {
                        font-size: 1.2rem;
                        font-weight: 700;
                        color: var(--dark);
                        margin-bottom: 0.2rem;
                    }

                    .sidebar .email-text {
                        font-size: 0.85rem;
                        color: var(--gray-600);
                        margin-bottom: 1rem;
                    }

                    .sidebar .member-since {
                        font-size: 0.78rem;
                        color: var(--gray-400);
                        padding-top: 1rem;
                        border-top: 1px solid var(--gray-100);
                    }

                    /* ── Tab Nav ── */
                    .tab-nav {
                        display: flex;
                        gap: 0.5rem;
                        margin-bottom: 1.5rem;
                    }

                    .tab-btn {
                        padding: 0.7rem 1.5rem;
                        background: var(--white);
                        border: 1px solid var(--gray-200);
                        border-radius: var(--radius);
                        color: var(--gray-600);
                        font-size: 0.9rem;
                        font-weight: 600;
                        cursor: pointer;
                        transition: all 0.3s;
                        font-family: 'Inter', sans-serif;
                        box-shadow: var(--shadow-sm);
                    }

                    .tab-btn:hover {
                        color: var(--primary);
                        border-color: var(--primary-light);
                    }

                    .tab-btn.active {
                        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
                        color: var(--white);
                        border-color: transparent;
                        box-shadow: 0 4px 15px rgba(255, 107, 53, 0.3);
                    }

                    /* ── Tab Content ── */
                    .tab-content {
                        display: none;
                    }

                    .tab-content.active {
                        display: block;
                    }

                    /* ── Cards ── */
                    .card {
                        background: var(--white);
                        border-radius: var(--radius-lg);
                        box-shadow: var(--shadow-md);
                        padding: 1.8rem;
                        margin-bottom: 1.5rem;
                    }

                    .card h3 {
                        font-size: 1.1rem;
                        font-weight: 700;
                        color: var(--dark);
                        margin-bottom: 1.2rem;
                        display: flex;
                        align-items: center;
                        gap: 0.5rem;
                    }

                    /* ── Forms ── */
                    .form-group {
                        margin-bottom: 1.2rem;
                    }

                    .form-group label {
                        display: block;
                        font-size: 0.82rem;
                        font-weight: 600;
                        color: var(--gray-600);
                        margin-bottom: 0.4rem;
                        text-transform: uppercase;
                        letter-spacing: 0.5px;
                    }

                    .form-group input,
                    .form-group textarea {
                        width: 100%;
                        padding: 0.75rem 1rem;
                        background: var(--gray-50);
                        border: 1px solid var(--gray-200);
                        border-radius: 10px;
                        color: var(--gray-800);
                        font-family: 'Inter', sans-serif;
                        font-size: 0.95rem;
                        transition: border-color 0.3s, box-shadow 0.3s;
                    }

                    .form-group input:focus,
                    .form-group textarea:focus {
                        outline: none;
                        border-color: var(--primary);
                        box-shadow: 0 0 0 3px rgba(255, 107, 53, 0.12);
                        background: var(--white);
                    }

                    .form-group textarea {
                        resize: vertical;
                        min-height: 80px;
                    }

                    .form-row {
                        display: grid;
                        grid-template-columns: 1fr 1fr;
                        gap: 1rem;
                    }

                    /* ── Buttons ── */
                    .btn {
                        padding: 0.75rem 1.8rem;
                        border: none;
                        border-radius: 10px;
                        font-family: 'Inter', sans-serif;
                        font-size: 0.9rem;
                        font-weight: 600;
                        cursor: pointer;
                        transition: all 0.3s;
                    }

                    .btn-primary {
                        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
                        color: var(--white);
                        box-shadow: 0 4px 15px rgba(255, 107, 53, 0.3);
                    }

                    .btn-primary:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 6px 20px rgba(255, 107, 53, 0.4);
                    }

                    /* ── Alerts ── */
                    .alert {
                        padding: 0.85rem 1.2rem;
                        border-radius: 10px;
                        margin-bottom: 1.2rem;
                        font-size: 0.9rem;
                        font-weight: 500;
                    }

                    .alert-success {
                        background: rgba(46, 204, 113, 0.1);
                        border: 1px solid rgba(46, 204, 113, 0.25);
                        color: var(--green);
                    }

                    .alert-error {
                        background: rgba(231, 76, 60, 0.08);
                        border: 1px solid rgba(231, 76, 60, 0.25);
                        color: var(--red);
                    }

                    /* ── Orders ── */
                    .orders-list {
                        display: flex;
                        flex-direction: column;
                        gap: 1rem;
                    }

                    .order-card {
                        background: var(--gray-50);
                        border: 1px solid var(--gray-200);
                        border-radius: 14px;
                        padding: 1.3rem 1.5rem;
                        transition: all 0.3s;
                    }

                    .order-card:hover {
                        border-color: var(--primary-light);
                        box-shadow: var(--shadow-sm);
                    }

                    .order-header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        margin-bottom: 0.8rem;
                    }

                    .order-id {
                        font-weight: 700;
                        color: var(--dark);
                        font-size: 1rem;
                    }

                    .order-badge {
                        padding: 0.3rem 0.8rem;
                        border-radius: 20px;
                        font-size: 0.75rem;
                        font-weight: 700;
                        text-transform: uppercase;
                        letter-spacing: 0.5px;
                    }

                    .badge-pending {
                        background: rgba(241, 196, 15, 0.12);
                        color: #D4A017;
                    }

                    .badge-confirmed {
                        background: rgba(52, 152, 219, 0.12);
                        color: #2980B9;
                    }

                    .badge-preparing {
                        background: rgba(155, 89, 182, 0.12);
                        color: #8E44AD;
                    }

                    .badge-delivered {
                        background: rgba(46, 204, 113, 0.12);
                        color: var(--green);
                    }

                    .badge-cancelled {
                        background: rgba(231, 76, 60, 0.12);
                        color: var(--red);
                    }

                    .order-meta {
                        display: flex;
                        gap: 2rem;
                        font-size: 0.85rem;
                        color: var(--gray-600);
                        margin-bottom: 0.8rem;
                    }

                    .order-items-list {
                        font-size: 0.85rem;
                        color: var(--gray-600);
                        padding-top: 0.8rem;
                        border-top: 1px solid var(--gray-200);
                    }

                    .order-items-list span {
                        color: var(--gray-800);
                        font-weight: 500;
                    }

                    .order-total {
                        font-weight: 700;
                        color: var(--primary);
                        font-size: 1.05rem;
                    }

                    .empty-state {
                        text-align: center;
                        padding: 3rem;
                        color: var(--gray-600);
                    }

                    .empty-state .icon {
                        font-size: 3rem;
                        margin-bottom: 1rem;
                    }

                    .empty-state p {
                        font-size: 1rem;
                    }

                    .empty-state a {
                        color: var(--primary);
                        text-decoration: none;
                        font-weight: 600;
                    }

                    .hidden-input {
                        display: none;
                    }

                    @media (max-width: 768px) {
                        .profile-container {
                            grid-template-columns: 1fr;
                        }

                        .sidebar {
                            position: static;
                        }

                        .form-row {
                            grid-template-columns: 1fr;
                        }

                        .tab-nav {
                            flex-wrap: wrap;
                        }

                        .order-meta {
                            flex-direction: column;
                            gap: 0.3rem;
                        }
                    }
                </style>
            </head>

            <body>
                <!-- Navbar -->
                <nav class="navbar">
                    <div class="nav-inner">
                        <a href="home.jsp" class="logo">🍽️ Feast<span>Express</span></a>
                        <div class="nav-links">
                            <a href="home.jsp">🏠 Home</a>
                            <a href="menu">Menu</a>
                            <a href="restaurants">Restaurants</a>
                            <a href="cart">🛒 Cart</a>
                            <a href="profile" class="active">👤 Profile</a>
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
                    <h1>👤 My Profile</h1>
                    <p>Manage your account, orders and preferences</p>
                </div>

                <div class="profile-container">
                    <!-- Sidebar -->
                    <aside class="sidebar">
                        <div class="avatar-wrapper">
                            <c:choose>
                                <c:when test="${not empty profileUser.profilePicture}">
                                    <img src="${profileUser.profilePicture}" alt="Profile" class="avatar"
                                        id="avatarImg">
                                </c:when>
                                <c:otherwise>
                                    <div class="avatar-placeholder" id="avatarPlaceholder">
                                        ${not empty profileUser.name ? profileUser.name.substring(0,1).toUpperCase() :
                                        'U'}
                                    </div>
                                </c:otherwise>
                            </c:choose>
                            <button class="avatar-upload-btn" onclick="document.getElementById('pictureInput').click();"
                                title="Change picture">📷</button>
                        </div>
                        <h2>${not empty profileUser.name ? profileUser.name : (not empty sessionScope.userNameDisplay ?
                            sessionScope.userNameDisplay : 'User')}</h2>
                        <div class="email-text">${not empty profileUser.email ? profileUser.email : ''}</div>
                        <div class="member-since">
                            Member since
                            <c:if test="${not empty profileUser.createdDate}">
                                <fmt:formatDate value="${profileUser.createdDate}" pattern="MMM yyyy" />
                            </c:if>
                        </div>

                        <form action="profile" method="post" enctype="multipart/form-data" id="pictureForm">
                            <input type="hidden" name="action" value="uploadPicture">
                            <input type="file" name="profilePicture" id="pictureInput" class="hidden-input"
                                accept="image/*" onchange="document.getElementById('pictureForm').submit();">
                        </form>
                    </aside>

                    <!-- Main Content -->
                    <main>
                        <c:if test="${not empty param.success}">
                            <div class="alert alert-success">✅ ${param.success}</div>
                        </c:if>
                        <c:if test="${not empty param.error}">
                            <div class="alert alert-error">❌ ${param.error}</div>
                        </c:if>

                        <div class="tab-nav">
                            <button class="tab-btn ${activeTab == 'profile' ? 'active' : ''}"
                                onclick="switchTab('profile', this)">👤 Profile</button>
                            <button class="tab-btn ${activeTab == 'orders' ? 'active' : ''}"
                                onclick="switchTab('orders', this)">📦 Orders</button>
                            <button class="tab-btn ${activeTab == 'settings' ? 'active' : ''}"
                                onclick="switchTab('settings', this)">⚙️ Settings</button>
                        </div>

                        <!-- PROFILE TAB -->
                        <div id="tab-profile" class="tab-content ${activeTab == 'profile' ? 'active' : ''}">
                            <!-- Account Overview Card -->
                            <div class="card">
                                <h3>👤 Account Overview</h3>
                                <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                                    <div style="background:var(--gray-50); border-radius:10px; padding:1rem;">
                                        <div
                                            style="font-size:0.75rem; font-weight:600; color:var(--gray-400); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.3rem;">
                                            User ID</div>
                                        <div style="font-size:1rem; font-weight:600; color:var(--dark);">
                                            #${profileUser.userId}</div>
                                    </div>
                                    <div style="background:var(--gray-50); border-radius:10px; padding:1rem;">
                                        <div
                                            style="font-size:0.75rem; font-weight:600; color:var(--gray-400); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.3rem;">
                                            Username</div>
                                        <div style="font-size:1rem; font-weight:600; color:var(--dark);">
                                            ${profileUser.userName}</div>
                                    </div>
                                    <div style="background:var(--gray-50); border-radius:10px; padding:1rem;">
                                        <div
                                            style="font-size:0.75rem; font-weight:600; color:var(--gray-400); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.3rem;">
                                            Full Name</div>
                                        <div style="font-size:1rem; font-weight:600; color:var(--dark);">${not empty
                                            profileUser.name ? profileUser.name : '—'}</div>
                                    </div>
                                    <div style="background:var(--gray-50); border-radius:10px; padding:1rem;">
                                        <div
                                            style="font-size:0.75rem; font-weight:600; color:var(--gray-400); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.3rem;">
                                            Email</div>
                                        <div style="font-size:1rem; font-weight:600; color:var(--dark);">${not empty
                                            profileUser.email ? profileUser.email : '—'}</div>
                                    </div>
                                    <div style="background:var(--gray-50); border-radius:10px; padding:1rem;">
                                        <div
                                            style="font-size:0.75rem; font-weight:600; color:var(--gray-400); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.3rem;">
                                            Phone</div>
                                        <div style="font-size:1rem; font-weight:600; color:var(--dark);">${not empty
                                            profileUser.phone ? profileUser.phone : '—'}</div>
                                    </div>
                                    <div style="background:var(--gray-50); border-radius:10px; padding:1rem;">
                                        <div
                                            style="font-size:0.75rem; font-weight:600; color:var(--gray-400); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.3rem;">
                                            Role</div>
                                        <div style="font-size:1rem; font-weight:600; color:var(--dark);">
                                            <span
                                                style="background:rgba(255,107,53,0.1); color:var(--primary); padding:0.2rem 0.6rem; border-radius:20px; font-size:0.82rem;">${profileUser.role}</span>
                                        </div>
                                    </div>
                                    <div style="background:var(--gray-50); border-radius:10px; padding:1rem;">
                                        <div
                                            style="font-size:0.75rem; font-weight:600; color:var(--gray-400); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.3rem;">
                                            Member Since</div>
                                        <div style="font-size:1rem; font-weight:600; color:var(--dark);">
                                            <c:choose>
                                                <c:when test="${not empty profileUser.createdDate}">
                                                    <fmt:formatDate value="${profileUser.createdDate}"
                                                        pattern="dd MMM yyyy, hh:mm a" />
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                    <div style="background:var(--gray-50); border-radius:10px; padding:1rem;">
                                        <div
                                            style="font-size:0.75rem; font-weight:600; color:var(--gray-400); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.3rem;">
                                            Last Login</div>
                                        <div style="font-size:1rem; font-weight:600; color:var(--dark);">
                                            <c:choose>
                                                <c:when test="${not empty profileUser.lastLoginDate}">
                                                    <fmt:formatDate value="${profileUser.lastLoginDate}"
                                                        pattern="dd MMM yyyy, hh:mm a" />
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                                <c:if test="${not empty profileUser.address}">
                                    <div
                                        style="margin-top:1rem; background:var(--gray-50); border-radius:10px; padding:1rem;">
                                        <div
                                            style="font-size:0.75rem; font-weight:600; color:var(--gray-400); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.3rem;">
                                            Address</div>
                                        <div style="font-size:1rem; font-weight:600; color:var(--dark);">
                                            ${profileUser.address}</div>
                                    </div>
                                </c:if>
                            </div>

                            <!-- Edit Information Card -->
                            <div class="card">
                                <h3>📝 Edit Information</h3>
                                <form action="profile" method="post">
                                    <input type="hidden" name="action" value="updateProfile">
                                    <div class="form-row">
                                        <div class="form-group">
                                            <label>Full Name</label>
                                            <input type="text" name="name" value="${profileUser.name}" required>
                                        </div>
                                        <div class="form-group">
                                            <label>Email</label>
                                            <input type="email" name="email" value="${profileUser.email}" required>
                                        </div>
                                    </div>
                                    <div class="form-row">
                                        <div class="form-group">
                                            <label>Phone</label>
                                            <input type="text" name="phone" value="${profileUser.phone}">
                                        </div>
                                        <div class="form-group">
                                            <label>Username</label>
                                            <input type="text" value="${profileUser.userName}" disabled
                                                style="opacity:0.5;cursor:not-allowed;">
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label>Address</label>
                                        <textarea name="address">${profileUser.address}</textarea>
                                    </div>
                                    <button type="submit" class="btn btn-primary">Save Changes</button>
                                </form>
                            </div>
                        </div>

                        <!-- ORDERS TAB -->
                        <div id="tab-orders" class="tab-content ${activeTab == 'orders' ? 'active' : ''}">
                            <div class="card">
                                <h3>📦 Order History</h3>
                                <c:choose>
                                    <c:when test="${not empty orders}">
                                        <div class="orders-list">
                                            <c:forEach var="order" items="${orders}">
                                                <div class="order-card">
                                                    <div class="order-header">
                                                        <span class="order-id">Order #${order.orderId}</span>
                                                        <c:set var="statusLower"
                                                            value="${order.status.toLowerCase()}" />
                                                        <span class="order-badge
                                                <c:choose>
                                                    <c:when test=" ${statusLower=='pending' }">badge-pending
                                    </c:when>
                                    <c:when test="${statusLower == 'confirmed'}">badge-confirmed</c:when>
                                    <c:when test="${statusLower == 'preparing'}">badge-preparing</c:when>
                                    <c:when test="${statusLower == 'delivered'}">badge-delivered</c:when>
                                    <c:when test="${statusLower == 'cancelled'}">badge-cancelled</c:when>
                                    <c:otherwise>badge-pending</c:otherwise>
                                </c:choose>
                                ">${order.status}</span>
                            </div>
                            <div class="order-meta">
                                <span>📅
                                    <fmt:formatDate value="${order.orderDate}" pattern="dd MMM yyyy, hh:mm a" />
                                </span>
                                <c:if test="${not empty order.deliveryAddress}">
                                    <span>🍽️ ${order.deliveryAddress}</span>
                                </c:if>
                                <span class="order-total">₹
                                    <fmt:formatNumber value="${order.totalAmount}" pattern="#,##0.00" />
                                </span>
                            </div>
                            <c:if test="${not empty order.orderItems}">
                                <div class="order-items-list">
                                    <c:forEach var="item" items="${order.orderItems}" varStatus="loop">
                                        <span>${item.itemName}</span> × ${item.quantity}
                                        <c:if test="${!loop.last}"> &nbsp;·&nbsp; </c:if>
                                    </c:forEach>
                                </div>
                            </c:if>
                            <c:if test="${statusLower != 'delivered' && statusLower != 'cancelled'}">
                                <div
                                    style="margin-top: 0.8rem; padding-top: 0.8rem; border-top: 1px solid var(--gray-200);">
                                    <form action="profile" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="markReceived">
                                        <input type="hidden" name="orderId" value="${order.orderId}">
                                        <button type="submit" class="btn btn-primary"
                                            style="padding:0.5rem 1.2rem; font-size:0.82rem;"
                                            onclick="return confirm('Mark this order as received?')">
                                            ✅ Mark as Received
                                        </button>
                                    </form>
                                </div>
                            </c:if>
                        </div>
                        </c:forEach>
                </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <div class="icon">📭</div>
                        <p>No orders yet. <a href="menu">Browse the menu</a> and place your first order!</p>
                    </div>
                </c:otherwise>
                </c:choose>
                </div>
                </div>

                <!-- SETTINGS TAB -->
                <div id="tab-settings" class="tab-content ${activeTab == 'settings' ? 'active' : ''}">
                    <div class="card">
                        <h3>🔒 Change Password</h3>
                        <form action="profile" method="post">
                            <input type="hidden" name="action" value="changePassword">
                            <div class="form-group">
                                <label>Current Password</label>
                                <input type="password" name="currentPassword" required>
                            </div>
                            <div class="form-row">
                                <div class="form-group">
                                    <label>New Password</label>
                                    <input type="password" name="newPassword" required minlength="4">
                                </div>
                                <div class="form-group">
                                    <label>Confirm New Password</label>
                                    <input type="password" name="confirmPassword" required minlength="4">
                                </div>
                            </div>
                            <button type="submit" class="btn btn-primary">Update Password</button>
                        </form>
                    </div>
                    <div class="card">
                        <h3>ℹ️ Account Info</h3>
                        <div class="form-row">
                            <div class="form-group">
                                <label>Role</label>
                                <input type="text" value="${profileUser.role}" disabled
                                    style="opacity:0.5;cursor:not-allowed;">
                            </div>
                            <div class="form-group">
                                <label>Last Login</label>
                                <input type="text" disabled style="opacity:0.5;cursor:not-allowed;"
                                    value="<fmt:formatDate value='${profileUser.lastLoginDate}' pattern='dd MMM yyyy, hh:mm a'/>">
                            </div>
                        </div>
                    </div>
                </div>
                </main>
                </div>

                <script>
                    function switchTab(tabName, btn) {
                        document.querySelectorAll('.tab-content').forEach(el => el.classList.remove('active'));
                        document.querySelectorAll('.tab-btn').forEach(el => el.classList.remove('active'));
                        document.getElementById('tab-' + tabName).classList.add('active');
                        btn.classList.add('active');
                        const url = new URL(window.location);
                        url.searchParams.set('tab', tabName);
                        window.history.replaceState({}, '', url);
                    }
                </script>
            </body>

            </html>