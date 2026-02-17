<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Contact Us — FeastExpress</title>
            <meta name="description"
                content="Get in touch with FeastExpress support. We're here to help with orders, payments, and more.">
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap"
                rel="stylesheet">
            <style>
                :root {
                    --primary: #FF6B35;
                    --primary-dark: #E85D26;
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
                    --radius: 12px;
                    --radius-lg: 20px;
                    --green: #2E7D32;
                }

                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

                body {
                    font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
                    color: var(--gray-800);
                    background: var(--gray-50);
                    -webkit-font-smoothing: antialiased;
                }

                /* NAVBAR */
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

                /* HERO */
                .contact-hero {
                    background: linear-gradient(135deg, var(--dark) 0%, var(--dark-light) 100%);
                    padding: 8rem 2rem 4rem;
                    text-align: center;
                    position: relative;
                    overflow: hidden;
                }

                .contact-hero::before {
                    content: '';
                    position: absolute;
                    width: 400px;
                    height: 400px;
                    border-radius: 50%;
                    background: radial-gradient(circle, rgba(255, 107, 53, 0.15) 0%, transparent 70%);
                    top: -100px;
                    right: -100px;
                }

                .contact-hero::after {
                    content: '';
                    position: absolute;
                    width: 300px;
                    height: 300px;
                    border-radius: 50%;
                    background: radial-gradient(circle, rgba(255, 200, 87, 0.1) 0%, transparent 70%);
                    bottom: -50px;
                    left: -50px;
                }

                .contact-hero h1 {
                    font-size: 2.8rem;
                    font-weight: 900;
                    color: var(--white);
                    margin-bottom: 0.8rem;
                    position: relative;
                    z-index: 1;
                }

                .contact-hero h1 .hl {
                    background: linear-gradient(135deg, var(--primary), #FF8F65);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                .contact-hero p {
                    font-size: 1.1rem;
                    color: rgba(255, 255, 255, 0.7);
                    max-width: 500px;
                    margin: 0 auto;
                    line-height: 1.7;
                    position: relative;
                    z-index: 1;
                }

                /* MAIN */
                .main-content {
                    max-width: 1100px;
                    margin: -3rem auto 0;
                    padding: 0 2rem 5rem;
                    position: relative;
                    z-index: 2;
                }

                /* CONTACT CARDS */
                .contact-cards {
                    display: grid;
                    grid-template-columns: repeat(3, 1fr);
                    gap: 1.5rem;
                    margin-bottom: 3rem;
                }

                .contact-card {
                    background: var(--white);
                    border-radius: var(--radius-lg);
                    padding: 2rem;
                    text-align: center;
                    box-shadow: var(--shadow-md);
                    transition: all 0.3s ease;
                }

                .contact-card:hover {
                    transform: translateY(-4px);
                    box-shadow: var(--shadow-lg);
                }

                .contact-card .card-icon {
                    font-size: 2.5rem;
                    margin-bottom: 1rem;
                }

                .contact-card h3 {
                    font-size: 1.05rem;
                    font-weight: 700;
                    color: var(--dark);
                    margin-bottom: 0.4rem;
                }

                .contact-card p {
                    font-size: 0.88rem;
                    color: var(--gray-600);
                    line-height: 1.6;
                    margin-bottom: 0.8rem;
                }

                .contact-card a {
                    color: var(--primary);
                    font-weight: 600;
                    text-decoration: none;
                    font-size: 0.9rem;
                }

                .contact-card a:hover {
                    text-decoration: underline;
                }

                /* FORM + MAP GRID */
                .form-map-grid {
                    display: grid;
                    grid-template-columns: 1.2fr 1fr;
                    gap: 2rem;
                    align-items: start;
                }

                /* FORM */
                .contact-form-card {
                    background: var(--white);
                    border-radius: var(--radius-lg);
                    padding: 2.5rem;
                    box-shadow: var(--shadow-md);
                }

                .contact-form-card h2 {
                    font-size: 1.5rem;
                    font-weight: 800;
                    color: var(--dark);
                    margin-bottom: 0.5rem;
                }

                .contact-form-card .subtitle {
                    color: var(--gray-600);
                    font-size: 0.92rem;
                    margin-bottom: 2rem;
                }

                .form-row {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 1rem;
                    margin-bottom: 1rem;
                }

                .form-group {
                    margin-bottom: 1rem;
                }

                .form-group label {
                    display: block;
                    font-size: 0.85rem;
                    font-weight: 600;
                    color: var(--gray-800);
                    margin-bottom: 0.4rem;
                }

                .form-group input,
                .form-group textarea,
                .form-group select {
                    width: 100%;
                    padding: 0.8rem 1rem;
                    border: 2px solid var(--gray-200);
                    border-radius: 10px;
                    font-family: inherit;
                    font-size: 0.92rem;
                    outline: none;
                    transition: border 0.3s, box-shadow 0.3s;
                    background: var(--white);
                }

                .form-group input:focus,
                .form-group textarea:focus,
                .form-group select:focus {
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px rgba(255, 107, 53, 0.1);
                }

                .form-group textarea {
                    min-height: 130px;
                    resize: vertical;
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
                    width: 100%;
                    justify-content: center;
                }

                .btn-primary:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 25px rgba(255, 107, 53, 0.4);
                }

                /* SUCCESS MESSAGE */
                .success-msg {
                    display: none;
                    background: rgba(46, 125, 50, 0.08);
                    border: 2px solid rgba(46, 125, 50, 0.2);
                    border-radius: var(--radius);
                    padding: 1.2rem 1.5rem;
                    text-align: center;
                    margin-bottom: 1rem;
                }

                .success-msg.show {
                    display: block;
                }

                .success-msg .icon {
                    font-size: 2rem;
                    margin-bottom: 0.5rem;
                }

                .success-msg h3 {
                    color: var(--green);
                    font-size: 1.1rem;
                    margin-bottom: 0.3rem;
                }

                .success-msg p {
                    color: var(--gray-600);
                    font-size: 0.88rem;
                }

                /* INFO SIDEBAR */
                .info-sidebar {
                    display: flex;
                    flex-direction: column;
                    gap: 1.5rem;
                }

                .info-card {
                    background: var(--white);
                    border-radius: var(--radius-lg);
                    padding: 2rem;
                    box-shadow: var(--shadow-md);
                }

                .info-card h3 {
                    font-size: 1.1rem;
                    font-weight: 700;
                    color: var(--dark);
                    margin-bottom: 1rem;
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .info-item {
                    display: flex;
                    gap: 0.8rem;
                    margin-bottom: 1rem;
                    align-items: flex-start;
                }

                .info-item .info-icon {
                    font-size: 1.2rem;
                    min-width: 24px;
                    text-align: center;
                }

                .info-item .info-text {
                    font-size: 0.9rem;
                    color: var(--gray-600);
                    line-height: 1.5;
                }

                .info-item .info-text strong {
                    color: var(--gray-800);
                    display: block;
                    margin-bottom: 2px;
                }

                .hours-grid {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 0.6rem;
                }

                .hours-item {
                    font-size: 0.85rem;
                    color: var(--gray-600);
                }

                .hours-item strong {
                    color: var(--gray-800);
                }

                /* FOOTER */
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

                @media(max-width:900px) {
                    .contact-cards {
                        grid-template-columns: 1fr;
                    }

                    .form-map-grid {
                        grid-template-columns: 1fr;
                    }
                }

                @media(max-width:768px) {
                    .contact-hero h1 {
                        font-size: 2rem;
                    }

                    .form-row {
                        grid-template-columns: 1fr;
                    }

                    .footer-inner {
                        grid-template-columns: 1fr 1fr;
                    }

                    .nav-links a:not(.btn-nav) {
                        display: none;
                    }
                }

                @media(max-width:480px) {
                    .footer-inner {
                        grid-template-columns: 1fr;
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
                                <a href="home.jsp">🏠 Home</a>
                                <a href="menu">Menu</a>
                                <a href="restaurants">Restaurants</a>
                                <a href="login.jsp">Login</a>
                                <a href="register.jsp" class="btn-nav">Sign Up Free</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </nav>

            <!-- HERO -->
            <section class="contact-hero">
                <h1>Get in <span class="hl">Touch</span></h1>
                <p>Have a question, feedback, or need assistance? We'd love to hear from you.</p>
            </section>

            <!-- MAIN CONTENT -->
            <div class="main-content">

                <!-- CONTACT CARDS -->
                <div class="contact-cards">
                    <div class="contact-card">
                        <div class="card-icon">📧</div>
                        <h3>Email Us</h3>
                        <p>Send us an email anytime and we'll respond within 24 hours.</p>
                        <a href="mailto:support@feastexpress.com">support@feastexpress.com</a>
                    </div>
                    <div class="contact-card">
                        <div class="card-icon">📞</div>
                        <h3>Call Us</h3>
                        <p>Speak directly with our support team during business hours.</p>
                        <a href="tel:+911234567890">+91 123-456-7890</a>
                    </div>
                    <div class="contact-card">
                        <div class="card-icon">📍</div>
                        <h3>Visit Us</h3>
                        <p>Come say hello at our office location.</p>
                        <a href="#">123 Food Street, Hyderabad</a>
                    </div>
                </div>

                <!-- FORM + INFO -->
                <div class="form-map-grid">
                    <div class="contact-form-card">
                        <h2>📝 Send us a message</h2>
                        <p class="subtitle">Fill out the form below and we'll get back to you as soon as possible.</p>

                        <div class="success-msg" id="successMsg">
                            <div class="icon">✅</div>
                            <h3>Message Sent!</h3>
                            <p>Thank you for reaching out. We'll get back to you within 24 hours.</p>
                        </div>

                        <form id="contactForm" onsubmit="return submitForm(event)">
                            <div class="form-row">
                                <div class="form-group">
                                    <label>Full Name *</label>
                                    <input type="text" name="name" required placeholder="Your name"
                                        value="${not empty sessionScope.userNameDisplay ? sessionScope.userNameDisplay : ''}">
                                </div>
                                <div class="form-group">
                                    <label>Email Address *</label>
                                    <input type="email" name="email" required placeholder="your@email.com">
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Subject *</label>
                                <select name="subject" required>
                                    <option value="">Select a topic...</option>
                                    <option value="order">Order Issue</option>
                                    <option value="delivery">Delivery Problem</option>
                                    <option value="payment">Payment / Refund</option>
                                    <option value="account">Account Help</option>
                                    <option value="feedback">Feedback / Suggestion</option>
                                    <option value="other">Other</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Order ID (if applicable)</label>
                                <input type="text" name="orderId" placeholder="e.g. #1234">
                            </div>
                            <div class="form-group">
                                <label>Message *</label>
                                <textarea name="message" required
                                    placeholder="Describe your issue or question in detail..."></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary">📧 Send Message</button>
                        </form>
                    </div>

                    <div class="info-sidebar">
                        <div class="info-card">
                            <h3>📍 Our Location</h3>
                            <div class="info-item">
                                <div class="info-icon">🏢</div>
                                <div class="info-text">
                                    <strong>FeastExpress HQ</strong>
                                    123 Food Street, Banjara Hills<br>Hyderabad, Telangana 500034
                                </div>
                            </div>
                            <div class="info-item">
                                <div class="info-icon">📧</div>
                                <div class="info-text">
                                    <strong>Email</strong>
                                    support@feastexpress.com
                                </div>
                            </div>
                            <div class="info-item">
                                <div class="info-icon">📞</div>
                                <div class="info-text">
                                    <strong>Phone</strong>
                                    +91 123-456-7890
                                </div>
                            </div>
                        </div>

                        <div class="info-card">
                            <h3>🕐 Support Hours</h3>
                            <div class="hours-grid">
                                <div class="hours-item"><strong>Mon – Fri</strong>9:00 AM – 9:00 PM</div>
                                <div class="hours-item"><strong>Saturday</strong>10:00 AM – 6:00 PM</div>
                                <div class="hours-item"><strong>Sunday</strong>10:00 AM – 4:00 PM</div>
                                <div class="hours-item"><strong>Holidays</strong>Closed</div>
                            </div>
                        </div>

                        <div class="info-card">
                            <h3>💡 Quick Links</h3>
                            <div class="info-item">
                                <div class="info-icon">❓</div>
                                <div class="info-text"><a href="helpCenter.jsp"
                                        style="color:var(--primary);text-decoration:none;font-weight:600;">Help Center &
                                        FAQ</a></div>
                            </div>
                            <div class="info-item">
                                <div class="info-icon">👤</div>
                                <div class="info-text"><a href="profile"
                                        style="color:var(--primary);text-decoration:none;font-weight:600;">My Profile &
                                        Orders</a></div>
                            </div>
                            <div class="info-item">
                                <div class="info-icon">🍽️</div>
                                <div class="info-text"><a href="menu"
                                        style="color:var(--primary);text-decoration:none;font-weight:600;">Browse
                                        Menu</a></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- FOOTER -->
            <footer>
                <div class="footer-inner">
                    <div class="footer-brand">
                        <a href="home.jsp" class="logo">🍽️ Feast<span>Express</span></a>
                        <p>Delivering happiness, one meal at a time. Fresh, fast, and always delicious.</p>
                    </div>
                    <div class="footer-col">
                        <h4>Explore</h4>
                        <a href="menu">Menu</a>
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
                window.addEventListener('scroll', function () { var n = document.getElementById('navbar'); if (window.scrollY > 50) { n.classList.add('scrolled'); } else { n.classList.remove('scrolled'); } });

                function submitForm(e) {
                    e.preventDefault();
                    document.getElementById('contactForm').style.display = 'none';
                    document.getElementById('successMsg').classList.add('show');
                    return false;
                }
            </script>
        </body>

        </html>