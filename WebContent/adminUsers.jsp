<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Manage Users — FeastExpress Admin</title>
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
                    --red: #C62828;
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
                    margin-bottom: 1.5rem;
                }

                .alert {
                    padding: 0.8rem 1rem;
                    border-radius: 10px;
                    font-size: 0.85rem;
                    font-weight: 500;
                    margin-bottom: 1rem;
                }

                .alert-success {
                    background: rgba(46, 125, 50, 0.1);
                    color: var(--green);
                }

                table {
                    width: 100%;
                    border-collapse: separate;
                    border-spacing: 0;
                }

                .table-card {
                    background: var(--white);
                    border-radius: 16px;
                    overflow: hidden;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
                }

                th {
                    background: var(--gray-50);
                    padding: 0.8rem 1rem;
                    text-align: left;
                    font-size: 0.78rem;
                    font-weight: 700;
                    color: var(--gray-600);
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                }

                td {
                    padding: 0.8rem 1rem;
                    border-top: 1px solid var(--gray-100);
                    font-size: 0.88rem;
                    vertical-align: middle;
                }

                tr:hover td {
                    background: rgba(255, 107, 53, 0.02);
                }

                .badge {
                    display: inline-block;
                    padding: 3px 10px;
                    border-radius: 20px;
                    font-size: 0.75rem;
                    font-weight: 600;
                }

                .badge-admin {
                    background: rgba(106, 27, 154, 0.12);
                    color: #6A1B9A;
                }

                .badge-customer {
                    background: rgba(21, 101, 192, 0.1);
                    color: var(--blue);
                }

                .badge-owner {
                    background: rgba(46, 125, 50, 0.12);
                    color: var(--green);
                }

                .btn {
                    padding: 0.4rem 0.8rem;
                    border: none;
                    border-radius: 10px;
                    font-weight: 700;
                    font-size: 0.8rem;
                    cursor: pointer;
                    font-family: inherit;
                    transition: all 0.2s;
                    text-decoration: none;
                    display: inline-flex;
                    align-items: center;
                    gap: 6px;
                }

                .btn-danger {
                    background: rgba(198, 40, 40, 0.1);
                    color: var(--red);
                }

                .btn-danger:hover {
                    background: rgba(198, 40, 40, 0.2);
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
                    <a href="admin?action=dashboard">📊 <span>Dashboard</span></a>
                    <a href="admin?action=manageRestaurants">🏪 <span>Restaurants</span></a>
                    <a href="admin?action=manageMenu">🍽️ <span>Menu Items</span></a>
                    <a href="admin?action=manageUsers" class="active">👥 <span>Users</span></a>
                </nav>
                <a href="home.jsp" class="logout">🏠 <span>Back to Site</span></a>
                <a href="logout" class="logout">🚪 <span>Logout</span></a>
            </div>

            <div class="main">
                <h1 class="page-title">👥 Manage Users</h1>
                <p class="page-subtitle">View and manage all registered users</p>

                <c:if test="${not empty param.success}">
                    <div class="alert alert-success">${param.success}</div>
                </c:if>

                <div class="table-card">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Username</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Role</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty users}">
                                    <c:forEach var="u" items="${users}">
                                        <tr>
                                            <td>${u.userId}</td>
                                            <td><strong>${u.name}</strong></td>
                                            <td>${u.userName}</td>
                                            <td>${u.email}</td>
                                            <td>${u.phone}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${u.role == 'ADMIN'}"><span
                                                            class="badge badge-admin">Admin</span></c:when>
                                                    <c:when test="${u.role == 'RESTAURANT_OWNER'}"><span
                                                            class="badge badge-owner">Owner</span></c:when>
                                                    <c:otherwise><span class="badge badge-customer">Customer</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:if test="${u.role != 'ADMIN'}">
                                                    <a href="admin?action=deleteUser&id=${u.userId}"
                                                        class="btn btn-danger"
                                                        onclick="return confirm('Delete user ${u.userName}?')">🗑️
                                                        Delete</a>
                                                </c:if>
                                                <c:if test="${u.role == 'ADMIN'}">
                                                    <span
                                                        style="font-size:0.8rem;color:var(--gray-400);">Protected</span>
                                                </c:if>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="7" style="text-align:center;padding:2rem;color:var(--gray-400);">No
                                            users registered yet.</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </body>

        </html>