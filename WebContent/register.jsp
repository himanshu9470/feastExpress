<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Sign Up — FeastExpress</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
                rel="stylesheet">
            <style>
                :root {
                    --primary: #FF6B35;
                    --primary-dark: #E85D26;
                    --dark: #1A1A2E;
                    --gray-100: #F1F3F5;
                    --gray-200: #E9ECEF;
                    --gray-400: #ADB5BD;
                    --gray-600: #6C757D;
                    --gray-800: #343A40;
                    --white: #FFFFFF;
                    --danger: #E74C3C;
                }

                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

                body {
                    font-family: 'Inter', sans-serif;
                    color: var(--gray-800);
                    min-height: 100vh;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    background: linear-gradient(135deg, #FFF5F0 0%, #FFF0E6 50%, #FFFBF5 100%);
                }

                .card {
                    background: var(--white);
                    border-radius: 20px;
                    padding: 2.5rem;
                    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
                    width: 100%;
                    max-width: 460px;
                    margin: 2rem;
                }

                .card-header {
                    text-align: center;
                    margin-bottom: 2rem;
                }

                .card-header .logo {
                    font-size: 1.5rem;
                    font-weight: 800;
                    color: var(--primary);
                    text-decoration: none;
                    display: inline-block;
                    margin-bottom: 1rem;
                }

                .card-header .logo span {
                    color: var(--dark);
                }

                .card-header h2 {
                    font-size: 1.5rem;
                    font-weight: 800;
                    color: var(--dark);
                    margin-bottom: 0.3rem;
                }

                .card-header p {
                    color: var(--gray-600);
                    font-size: 0.9rem;
                }

                .alert {
                    padding: 0.8rem 1rem;
                    border-radius: 10px;
                    font-size: 0.85rem;
                    font-weight: 500;
                    margin-bottom: 1.5rem;
                }

                .alert-error {
                    background: rgba(231, 76, 60, 0.1);
                    color: var(--danger);
                    border: 1px solid rgba(231, 76, 60, 0.2);
                }

                .alert-success {
                    background: rgba(76, 175, 80, 0.1);
                    color: #2E7D32;
                    border: 1px solid rgba(76, 175, 80, 0.2);
                }

                .form-row {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 0.8rem;
                }

                .form-group {
                    margin-bottom: 1rem;
                }

                label {
                    display: block;
                    font-weight: 600;
                    font-size: 0.83rem;
                    color: var(--gray-800);
                    margin-bottom: 0.35rem;
                }

                input[type="text"],
                input[type="password"],
                input[type="email"],
                input[type="tel"],
                textarea {
                    width: 100%;
                    padding: 0.75rem 1rem;
                    border: 2px solid var(--gray-200);
                    border-radius: 10px;
                    font-size: 0.92rem;
                    font-family: inherit;
                    transition: border-color 0.2s;
                    outline: none;
                    resize: vertical;
                }

                input:focus,
                textarea:focus {
                    border-color: var(--primary);
                }

                textarea {
                    min-height: 60px;
                }

                .btn {
                    width: 100%;
                    padding: 0.9rem;
                    border: none;
                    border-radius: 10px;
                    font-size: 1rem;
                    font-weight: 700;
                    cursor: pointer;
                    font-family: inherit;
                    background: linear-gradient(135deg, var(--primary), var(--primary-dark));
                    color: var(--white);
                    transition: all 0.3s;
                    box-shadow: 0 4px 15px rgba(255, 107, 53, 0.3);
                }

                .btn:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 25px rgba(255, 107, 53, 0.4);
                }

                .footer-text {
                    text-align: center;
                    margin-top: 1.5rem;
                    font-size: 0.88rem;
                    color: var(--gray-600);
                }

                .footer-text a {
                    color: var(--primary);
                    font-weight: 600;
                    text-decoration: none;
                }

                .footer-text a:hover {
                    text-decoration: underline;
                }

                @media (max-width: 500px) {
                    .form-row {
                        grid-template-columns: 1fr;
                    }
                }
            </style>
        </head>

        <body>
            <div class="card">
                <div class="card-header">
                    <a href="home.jsp" class="logo">🍽️ Feast<span>Express</span></a>
                    <h2>Create Your Account</h2>
                    <p>Join FeastExpress and start ordering</p>
                </div>

                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-error">${errorMessage}</div>
                </c:if>
                <c:if test="${not empty successMessage}">
                    <div class="alert alert-success">${successMessage}</div>
                </c:if>

                <form action="register" method="POST">
                    <div class="form-group">
                        <label for="name">Full Name</label>
                        <input type="text" id="name" name="name" placeholder="Your full name" required>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="username">Username</label>
                            <input type="text" id="username" name="username" placeholder="Choose a username" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" id="email" name="email" placeholder="you@example.com" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="password" placeholder="Create a password"
                                required>
                        </div>
                        <div class="form-group">
                            <label for="phone">Phone</label>
                            <input type="tel" id="phone" name="phone" placeholder="Your phone number">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="address">Delivery Address</label>
                        <textarea id="address" name="address" placeholder="Enter your delivery address"></textarea>
                    </div>
                    <button type="submit" class="btn">🚀 Create Account</button>
                </form>
                <p class="footer-text">Already have an account? <a href="login.jsp">Sign in</a></p>
            </div>
        </body>

        </html>