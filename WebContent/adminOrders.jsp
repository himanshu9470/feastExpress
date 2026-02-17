<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Manage Orders — FeastExpress Admin</title>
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
                        --red: #E74C3C;
                        --blue: #1565C0;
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

                    .orders-table {
                        width: 100%;
                        background: var(--white);
                        border-radius: 16px;
                        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
                        overflow: hidden;
                    }

                    .orders-table table {
                        width: 100%;
                        border-collapse: collapse;
                    }

                    .orders-table th {
                        background: var(--gray-100);
                        padding: 0.85rem 1rem;
                        text-align: left;
                        font-size: 0.8rem;
                        font-weight: 700;
                        text-transform: uppercase;
                        letter-spacing: 0.5px;
                        color: var(--gray-600);
                    }

                    .orders-table td {
                        padding: 0.85rem 1rem;
                        border-top: 1px solid var(--gray-100);
                        font-size: 0.9rem;
                        vertical-align: middle;
                    }

                    .orders-table tr:hover td {
                        background: rgba(255, 107, 53, 0.03);
                    }

                    .badge {
                        padding: 0.25rem 0.6rem;
                        border-radius: 20px;
                        font-size: 0.72rem;
                        font-weight: 700;
                        text-transform: uppercase;
                        letter-spacing: 0.3px;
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

                    .btn-sm {
                        padding: 0.35rem 0.7rem;
                        border: none;
                        border-radius: 8px;
                        font-family: 'Inter', sans-serif;
                        font-size: 0.78rem;
                        font-weight: 600;
                        cursor: pointer;
                        transition: all 0.2s;
                    }

                    .btn-green {
                        background: rgba(46, 125, 50, 0.1);
                        color: var(--green);
                    }

                    .btn-green:hover {
                        background: rgba(46, 125, 50, 0.2);
                    }

                    .btn-red {
                        background: rgba(231, 76, 60, 0.1);
                        color: var(--red);
                    }

                    .btn-red:hover {
                        background: rgba(231, 76, 60, 0.2);
                    }

                    .btn-blue {
                        background: rgba(21, 101, 192, 0.1);
                        color: var(--blue);
                    }

                    .btn-blue:hover {
                        background: rgba(21, 101, 192, 0.2);
                    }

                    .actions-cell {
                        display: flex;
                        gap: 0.4rem;
                        flex-wrap: wrap;
                    }

                    .order-items-small {
                        font-size: 0.8rem;
                        color: var(--gray-600);
                        max-width: 200px;
                    }

                    .order-items-small span {
                        font-weight: 500;
                        color: var(--gray-800);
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

                    @media(max-width:768px) {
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

                        .orders-table {
                            overflow-x: auto;
                        }
                    }
                </style>
            </head>

            <body>
                <div class="sidebar">
                    <a href="admin?action=dashboard" class="logo">🍽️ Feast<span>Express</span></a>
                    <nav>
                        <a href="admin?action=dashboard">📊 <span>Dashboard</span></a>
                        <a href="admin?action=manageRestaurants">🏪 <span>Restaurants</span></a>
                        <a href="admin?action=manageMenu">🍽️ <span>Menu Items</span></a>
                        <a href="admin?action=manageOrders" class="active">📦 <span>Orders</span></a>
                        <a href="admin?action=manageUsers">👥 <span>Users</span></a>
                    </nav>
                    <a href="home.jsp" class="logout">🏠 <span>Back to Site</span></a>
                    <a href="logout" class="logout">🚪 <span>Logout</span></a>
                </div>

                <div class="main">
                    <h1 class="page-title">📦 Manage Orders</h1>
                    <p class="page-subtitle">View all customer orders and update their status</p>

                    <c:if test="${not empty param.success}">
                        <div class="alert alert-success">✅ ${param.success}</div>
                    </c:if>

                    <div class="orders-table">
                        <c:choose>
                            <c:when test="${not empty orders}">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Order #</th>
                                            <th>Customer</th>
                                            <th>Restaurant</th>
                                            <th>Items</th>
                                            <th>Total</th>
                                            <th>Date</th>
                                            <th>Status</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="order" items="${orders}">
                                            <c:set var="sl" value="${order.status.toLowerCase()}" />
                                            <tr>
                                                <td><strong>#${order.orderId}</strong></td>
                                                <td>${order.specialInstructions}</td>
                                                <td>${order.deliveryAddress}</td>
                                                <td>
                                                    <div class="order-items-small">
                                                        <c:forEach var="item" items="${order.orderItems}"
                                                            varStatus="loop">
                                                            <span>${item.itemName}</span>×${item.quantity}<c:if
                                                                test="${!loop.last}">, </c:if>
                                                        </c:forEach>
                                                    </div>
                                                </td>
                                                <td><strong>₹
                                                        <fmt:formatNumber value="${order.totalAmount}"
                                                            pattern="#,##0.00" />
                                                    </strong></td>
                                                <td>
                                                    <fmt:formatDate value="${order.orderDate}" pattern="dd MMM yy" />
                                                </td>
                                                <td>
                                                    <span class="badge
                                            <c:choose>
                                                <c:when test=" ${sl=='pending' }">badge-pending
                            </c:when>
                            <c:when test="${sl == 'confirmed'}">badge-confirmed</c:when>
                            <c:when test="${sl == 'preparing'}">badge-preparing</c:when>
                            <c:when test="${sl == 'delivered'}">badge-delivered</c:when>
                            <c:when test="${sl == 'cancelled'}">badge-cancelled</c:when>
                            <c:otherwise>badge-pending</c:otherwise>
                        </c:choose>
                        ">${order.status}</span>
                        </td>
                        <td>
                            <div class="actions-cell">
                                <c:if test="${sl != 'delivered' && sl != 'cancelled'}">
                                    <form action="admin" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="updateOrderStatus">
                                        <input type="hidden" name="orderId" value="${order.orderId}">
                                        <input type="hidden" name="status" value="DELIVERED">
                                        <button type="submit" class="btn-sm btn-green"
                                            onclick="return confirm('Mark as delivered?')">✅ Delivered</button>
                                    </form>
                                    <form action="admin" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="updateOrderStatus">
                                        <input type="hidden" name="orderId" value="${order.orderId}">
                                        <input type="hidden" name="status" value="CANCELLED">
                                        <button type="submit" class="btn-sm btn-red"
                                            onclick="return confirm('Cancel this order?')">❌ Cancel</button>
                                    </form>
                                </c:if>
                                <c:if test="${sl == 'pending'}">
                                    <form action="admin" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="updateOrderStatus">
                                        <input type="hidden" name="orderId" value="${order.orderId}">
                                        <input type="hidden" name="status" value="CONFIRMED">
                                        <button type="submit" class="btn-sm btn-blue">📋 Confirm</button>
                                    </form>
                                </c:if>
                                <c:if test="${sl == 'delivered' || sl == 'cancelled'}">
                                    <span style="color:var(--gray-400); font-size:0.8rem;">—</span>
                                </c:if>
                            </div>
                        </td>
                        </tr>
                        </c:forEach>
                        </tbody>
                        </table>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <div class="icon">📭</div>
                                <p>No orders yet.</p>
                            </div>
                        </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </body>

            </html>