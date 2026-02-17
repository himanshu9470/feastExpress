<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Manage Restaurants — FeastExpress Admin</title>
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

                .alert-error {
                    background: rgba(198, 40, 40, 0.1);
                    color: var(--red);
                }

                .form-card {
                    background: var(--white);
                    border-radius: 16px;
                    padding: 1.8rem;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
                    margin-bottom: 1.5rem;
                }

                .form-card h2 {
                    font-size: 1.1rem;
                    font-weight: 700;
                    color: var(--dark);
                    margin-bottom: 1rem;
                }

                .form-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                    gap: 1rem;
                }

                .form-group {
                    display: flex;
                    flex-direction: column;
                    gap: 0.3rem;
                }

                .form-group label {
                    font-size: 0.8rem;
                    font-weight: 600;
                    color: var(--gray-600);
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                }

                .form-group input,
                .form-group textarea,
                .form-group select {
                    padding: 0.7rem 1rem;
                    border: 1.5px solid var(--gray-200);
                    border-radius: 10px;
                    font-size: 0.9rem;
                    font-family: inherit;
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
                    min-height: 70px;
                }

                .form-actions {
                    display: flex;
                    gap: 0.8rem;
                    margin-top: 1rem;
                }

                .btn {
                    padding: 0.7rem 1.5rem;
                    border: none;
                    border-radius: 10px;
                    font-weight: 700;
                    font-size: 0.9rem;
                    cursor: pointer;
                    font-family: inherit;
                    transition: all 0.2s;
                    text-decoration: none;
                    display: inline-flex;
                    align-items: center;
                    gap: 6px;
                }

                .btn-primary {
                    background: var(--primary);
                    color: var(--white);
                }

                .btn-primary:hover {
                    background: var(--primary-dark);
                    transform: translateY(-1px);
                }

                .btn-secondary {
                    background: var(--gray-200);
                    color: var(--gray-800);
                }

                .btn-secondary:hover {
                    background: var(--gray-400);
                }

                .btn-danger {
                    background: rgba(198, 40, 40, 0.1);
                    color: var(--red);
                }

                .btn-danger:hover {
                    background: rgba(198, 40, 40, 0.2);
                }

                .btn-sm {
                    padding: 0.4rem 0.8rem;
                    font-size: 0.8rem;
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

                .badge-active {
                    background: rgba(46, 125, 50, 0.12);
                    color: var(--green);
                }

                .badge-inactive {
                    background: rgba(198, 40, 40, 0.1);
                    color: var(--red);
                }

                .actions {
                    display: flex;
                    gap: 0.5rem;
                }

                .checkbox-group {
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                    padding-top: 1.5rem;
                }

                .checkbox-group input[type="checkbox"] {
                    width: 18px;
                    height: 18px;
                    accent-color: var(--primary);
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

                    .form-grid {
                        grid-template-columns: 1fr;
                    }
                }
            </style>
        </head>

        <body>
            <div class="sidebar">
                <a href="admin?action=dashboard" class="logo">🍽️ Feast<span>Express</span></a>
                <nav>
                    <a href="admin?action=dashboard">📊 <span>Dashboard</span></a>
                    <a href="admin?action=manageRestaurants" class="active">🏪 <span>Restaurants</span></a>
                    <a href="admin?action=manageMenu">🍽️ <span>Menu Items</span></a>
                    <a href="admin?action=manageUsers">👥 <span>Users</span></a>
                </nav>
                <a href="home.jsp" class="logout">🏠 <span>Back to Site</span></a>
                <a href="logout" class="logout">🚪 <span>Logout</span></a>
            </div>

            <div class="main">
                <h1 class="page-title">🏪 Manage Restaurants</h1>
                <p class="page-subtitle">Add, edit, and manage restaurants on the platform</p>

                <c:if test="${not empty param.success}">
                    <div class="alert alert-success">${param.success}</div>
                </c:if>

                <!-- Add / Edit Form -->
                <div class="form-card">
                    <h2>${editMode ? '✏️ Edit Restaurant' : '➕ Add New Restaurant'}</h2>
                    <form method="post" action="admin">
                        <input type="hidden" name="action" value="${editMode ? 'updateRestaurant' : 'addRestaurant'}">
                        <c:if test="${editMode}">
                            <input type="hidden" name="restaurantId" value="${restaurant.restaurantId}">
                        </c:if>
                        <div class="form-grid">
                            <div class="form-group">
                                <label>Restaurant Name *</label>
                                <input type="text" name="name" value="${editMode ? restaurant.name : ''}" required>
                            </div>
                            <div class="form-group">
                                <label>Cuisine Type *</label>
                                <input type="text" name="cuisineType" value="${editMode ? restaurant.cuisineType : ''}"
                                    required placeholder="e.g. Italian, Indian, Chinese">
                            </div>
                            <div class="form-group">
                                <label>Phone</label>
                                <input type="text" name="phone" value="${editMode ? restaurant.phone : ''}">
                            </div>
                            <div class="form-group">
                                <label>Email</label>
                                <input type="email" name="email" value="${editMode ? restaurant.email : ''}">
                            </div>
                            <div class="form-group">
                                <label>Address</label>
                                <input type="text" name="address" value="${editMode ? restaurant.address : ''}">
                            </div>
                            <div class="form-group">
                                <label>Opening Hours</label>
                                <input type="text" name="openingHours"
                                    value="${editMode ? restaurant.openingHours : ''}" placeholder="e.g. 9AM - 10PM">
                            </div>
                            <div class="form-group">
                                <label>Image URL</label>
                                <input type="text" name="imageUrl" value="${editMode ? restaurant.imageUrl : ''}">
                            </div>
                            <c:if test="${editMode}">
                                <div class="form-group">
                                    <label>Rating</label>
                                    <input type="number" name="rating" step="0.1" min="0" max="5"
                                        value="${restaurant.rating}">
                                </div>
                                <div class="checkbox-group">
                                    <input type="checkbox" name="isActive" id="isActive" ${restaurant.active ? 'checked'
                                        : '' }>
                                    <label for="isActive" style="text-transform:none;font-size:0.9rem;">Active</label>
                                </div>
                            </c:if>
                        </div>
                        <div class="form-group" style="margin-top:1rem;">
                            <label>Description</label>
                            <textarea name="description">${editMode ? restaurant.description : ''}</textarea>
                        </div>
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">${editMode ? '💾 Update' : '➕ Add'}
                                Restaurant</button>
                            <c:if test="${editMode}">
                                <a href="admin?action=manageRestaurants" class="btn btn-secondary">Cancel</a>
                            </c:if>
                        </div>
                    </form>
                </div>

                <!-- Restaurant List -->
                <div class="table-card">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Cuisine</th>
                                <th>Rating</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty restaurants}">
                                    <c:forEach var="r" items="${restaurants}">
                                        <tr>
                                            <td>${r.restaurantId}</td>
                                            <td><strong>${r.name}</strong></td>
                                            <td>${r.cuisineType}</td>
                                            <td>⭐ ${r.rating}</td>
                                            <td>
                                                <span class="badge ${r.active ? 'badge-active' : 'badge-inactive'}">
                                                    ${r.active ? 'Active' : 'Inactive'}
                                                </span>
                                            </td>
                                            <td>
                                                <div class="actions">
                                                    <a href="admin?action=editRestaurant&id=${r.restaurantId}"
                                                        class="btn btn-secondary btn-sm">✏️ Edit</a>
                                                    <a href="admin?action=deleteRestaurant&id=${r.restaurantId}"
                                                        class="btn btn-danger btn-sm"
                                                        onclick="return confirm('Delete this restaurant?')">🗑️
                                                        Delete</a>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="6" style="text-align:center;padding:2rem;color:var(--gray-400);">No
                                            restaurants yet. Add one above!</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </body>

        </html>