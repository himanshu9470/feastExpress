<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Help Center — FeastExpress</title>
            <meta name="description" content="Get help with your FeastExpress orders, account, payments, and more.">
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

                /* HERO BANNER */
                .help-hero {
                    background: linear-gradient(135deg, #FFF5F0 0%, #FFF0E6 40%, #FFFBF5 100%);
                    padding: 8rem 2rem 4rem;
                    text-align: center;
                    position: relative;
                    overflow: hidden;
                }

                .help-hero::before {
                    content: '';
                    position: absolute;
                    width: 400px;
                    height: 400px;
                    border-radius: 50%;
                    background: radial-gradient(circle, rgba(255, 107, 53, 0.1) 0%, transparent 70%);
                    top: -80px;
                    right: -80px;
                }

                .help-hero h1 {
                    font-size: 2.8rem;
                    font-weight: 900;
                    color: var(--dark);
                    margin-bottom: 0.8rem;
                }

                .help-hero h1 .hl {
                    background: linear-gradient(135deg, var(--primary), #FF3D00);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                .help-hero p {
                    font-size: 1.1rem;
                    color: var(--gray-600);
                    max-width: 550px;
                    margin: 0 auto 2rem;
                    line-height: 1.7;
                }

                /* SEARCH */
                .search-box {
                    max-width: 520px;
                    margin: 0 auto;
                    position: relative;
                }

                .search-box input {
                    width: 100%;
                    padding: 1rem 1.5rem 1rem 3rem;
                    border: 2px solid var(--gray-200);
                    border-radius: 14px;
                    font-size: 1rem;
                    font-family: inherit;
                    outline: none;
                    transition: border 0.3s;
                    background: var(--white);
                }

                .search-box input:focus {
                    border-color: var(--primary);
                }

                .search-box::before {
                    content: '🔍';
                    position: absolute;
                    left: 1rem;
                    top: 50%;
                    transform: translateY(-50%);
                    font-size: 1.1rem;
                }

                /* MAIN */
                .main-content {
                    max-width: 1100px;
                    margin: 0 auto;
                    padding: 3rem 2rem 5rem;
                }

                /* FAQ SECTION */
                .section-title {
                    font-size: 1.6rem;
                    font-weight: 800;
                    color: var(--dark);
                    margin-bottom: 0.5rem;
                }

                .section-subtitle {
                    color: var(--gray-600);
                    margin-bottom: 2rem;
                    font-size: 0.95rem;
                }

                .topics-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                    gap: 1.2rem;
                    margin-bottom: 3.5rem;
                }

                .topic-card {
                    background: var(--white);
                    border: 2px solid var(--gray-100);
                    border-radius: var(--radius-lg);
                    padding: 1.8rem 1.5rem;
                    text-align: center;
                    transition: all 0.3s ease;
                    cursor: pointer;
                    text-decoration: none;
                    color: inherit;
                }

                .topic-card:hover {
                    border-color: var(--primary);
                    transform: translateY(-4px);
                    box-shadow: var(--shadow-md);
                }

                .topic-icon {
                    font-size: 2.5rem;
                    margin-bottom: 0.8rem;
                }

                .topic-card h3 {
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--dark);
                    margin-bottom: 0.4rem;
                }

                .topic-card p {
                    font-size: 0.82rem;
                    color: var(--gray-600);
                    line-height: 1.5;
                }

                /* FAQ ACCORDION */
                .faq-list {
                    max-width: 800px;
                    margin: 0 auto 3rem;
                }

                .faq-item {
                    border: 2px solid var(--gray-100);
                    border-radius: var(--radius);
                    margin-bottom: 0.8rem;
                    overflow: hidden;
                    transition: border-color 0.3s;
                }

                .faq-item.active {
                    border-color: var(--primary);
                }

                .faq-question {
                    width: 100%;
                    background: none;
                    border: none;
                    padding: 1.2rem 1.5rem;
                    font-size: 1rem;
                    font-weight: 600;
                    color: var(--dark);
                    text-align: left;
                    cursor: pointer;
                    font-family: inherit;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    transition: color 0.3s;
                }

                .faq-question:hover {
                    color: var(--primary);
                }

                .faq-arrow {
                    font-size: 0.8rem;
                    transition: transform 0.3s;
                    color: var(--gray-400);
                }

                .faq-item.active .faq-arrow {
                    transform: rotate(180deg);
                    color: var(--primary);
                }

                .faq-answer {
                    max-height: 0;
                    overflow: hidden;
                    transition: max-height 0.35s ease, padding 0.35s ease;
                }

                .faq-item.active .faq-answer {
                    max-height: 300px;
                }

                .faq-answer-inner {
                    padding: 0 1.5rem 1.3rem;
                    color: var(--gray-600);
                    font-size: 0.92rem;
                    line-height: 1.7;
                }

                /* CONTACT CTA */
                .contact-cta {
                    background: linear-gradient(135deg, var(--dark) 0%, var(--dark-light) 100%);
                    border-radius: var(--radius-lg);
                    padding: 3rem;
                    text-align: center;
                    color: var(--white);
                }

                .contact-cta h2 {
                    font-size: 1.8rem;
                    font-weight: 800;
                    margin-bottom: 0.6rem;
                }

                .contact-cta p {
                    color: rgba(255, 255, 255, 0.7);
                    margin-bottom: 1.5rem;
                    font-size: 1rem;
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

                @media(max-width:768px) {
                    .help-hero h1 {
                        font-size: 2rem;
                    }

                    .topics-grid {
                        grid-template-columns: 1fr 1fr;
                    }

                    .footer-inner {
                        grid-template-columns: 1fr 1fr;
                    }

                    .nav-links a:not(.btn-nav) {
                        display: none;
                    }
                }

                @media(max-width:480px) {
                    .topics-grid {
                        grid-template-columns: 1fr;
                    }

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
            <section class="help-hero">
                <h1>How can we <span class="hl">help you?</span></h1>
                <p>Find answers to common questions, troubleshoot issues, or reach out to our support team.</p>
                <div class="search-box">
                    <input type="text" placeholder="Search for help topics..." id="searchInput" onkeyup="filterFAQ()">
                </div>
            </section>

            <!-- MAIN CONTENT -->
            <div class="main-content">

                <!-- TOPICS -->
                <h2 class="section-title">📚 Browse by Topic</h2>
                <p class="section-subtitle">Select a category to find quick answers</p>
                <div class="topics-grid">
                    <div class="topic-card" onclick="scrollToFAQ()">
                        <div class="topic-icon">🛒</div>
                        <h3>Ordering</h3>
                        <p>How to place, modify, or cancel orders</p>
                    </div>
                    <div class="topic-card" onclick="scrollToFAQ()">
                        <div class="topic-icon">🚚</div>
                        <h3>Delivery</h3>
                        <p>Tracking, delivery times, and addresses</p>
                    </div>
                    <div class="topic-card" onclick="scrollToFAQ()">
                        <div class="topic-icon">💳</div>
                        <h3>Payments</h3>
                        <p>Payment methods, refunds, and billing</p>
                    </div>
                    <div class="topic-card" onclick="scrollToFAQ()">
                        <div class="topic-icon">👤</div>
                        <h3>Account</h3>
                        <p>Profile settings, passwords, and security</p>
                    </div>
                    <div class="topic-card" onclick="scrollToFAQ()">
                        <div class="topic-icon">🍽️</div>
                        <h3>Restaurants</h3>
                        <p>Restaurant info, hours, and menus</p>
                    </div>
                    <div class="topic-card" onclick="scrollToFAQ()">
                        <div class="topic-icon">⚙️</div>
                        <h3>Technical</h3>
                        <p>App issues, bugs, and troubleshooting</p>
                    </div>
                </div>

                <!-- FAQ -->
                <h2 class="section-title" id="faqSection">❓ Frequently Asked Questions</h2>
                <p class="section-subtitle">Quick answers to common questions</p>
                <div class="faq-list">
                    <div class="faq-item">
                        <button class="faq-question" onclick="toggleFAQ(this)">
                            How do I place an order?
                            <span class="faq-arrow">▼</span>
                        </button>
                        <div class="faq-answer">
                            <div class="faq-answer-inner">
                                Browse our <strong>Menu</strong> or <strong>Restaurants</strong> page, add items to your
                                cart, then proceed to checkout. You'll need to be logged in to complete your order.
                            </div>
                        </div>
                    </div>
                    <div class="faq-item">
                        <button class="faq-question" onclick="toggleFAQ(this)">
                            Can I cancel or modify my order?
                            <span class="faq-arrow">▼</span>
                        </button>
                        <div class="faq-answer">
                            <div class="faq-answer-inner">
                                You can contact our support team to cancel an order while it's still in
                                <strong>PENDING</strong> status. Once the restaurant starts preparing your food,
                                cancellation may not be possible.
                            </div>
                        </div>
                    </div>
                    <div class="faq-item">
                        <button class="faq-question" onclick="toggleFAQ(this)">
                            How do I track my delivery?
                            <span class="faq-arrow">▼</span>
                        </button>
                        <div class="faq-answer">
                            <div class="faq-answer-inner">
                                Go to your <strong>Profile → Orders</strong> tab to see the current status of your
                                order. You'll see updates as your order moves from Pending → Confirmed → Preparing →
                                Delivered.
                            </div>
                        </div>
                    </div>
                    <div class="faq-item">
                        <button class="faq-question" onclick="toggleFAQ(this)">
                            What payment methods do you accept?
                            <span class="faq-arrow">▼</span>
                        </button>
                        <div class="faq-answer">
                            <div class="faq-answer-inner">
                                We currently support <strong>Cash on Delivery (COD)</strong>. Additional payment options
                                like credit cards and UPI are coming soon.
                            </div>
                        </div>
                    </div>
                    <div class="faq-item">
                        <button class="faq-question" onclick="toggleFAQ(this)">
                            How do I confirm that I received my order?
                            <span class="faq-arrow">▼</span>
                        </button>
                        <div class="faq-answer">
                            <div class="faq-answer-inner">
                                Go to your <strong>Profile → Orders</strong> tab and click the <strong>"✅ Mark as
                                    Received"</strong> button on your order. This confirms delivery and updates the
                                order status.
                            </div>
                        </div>
                    </div>
                    <div class="faq-item">
                        <button class="faq-question" onclick="toggleFAQ(this)">
                            How do I change my password?
                            <span class="faq-arrow">▼</span>
                        </button>
                        <div class="faq-answer">
                            <div class="faq-answer-inner">
                                Go to your <strong>Profile → Settings</strong> tab. Enter your current password followed
                                by your new password and click "Update Password".
                            </div>
                        </div>
                    </div>
                    <div class="faq-item">
                        <button class="faq-question" onclick="toggleFAQ(this)">
                            What are the delivery hours?
                            <span class="faq-arrow">▼</span>
                        </button>
                        <div class="faq-answer">
                            <div class="faq-answer-inner">
                                Delivery hours depend on each restaurant's operating schedule. Check the restaurant's
                                page for specific hours. Most restaurants deliver between <strong>9:00 AM – 10:00
                                    PM</strong>.
                            </div>
                        </div>
                    </div>
                    <div class="faq-item">
                        <button class="faq-question" onclick="toggleFAQ(this)">
                            How do I update my profile information?
                            <span class="faq-arrow">▼</span>
                        </button>
                        <div class="faq-answer">
                            <div class="faq-answer-inner">
                                Go to your <strong>Profile → Profile</strong> tab. You can update your name, email,
                                phone, and address. Click "Save Changes" to apply updates.
                            </div>
                        </div>
                    </div>
                </div>

                <!-- CONTACT CTA -->
                <div class="contact-cta">
                    <h2>Still need help?</h2>
                    <p>Our support team is ready to assist you with any questions or issues.</p>
                    <a href="contactUs.jsp" class="btn btn-primary">📧 Contact Support</a>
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

                function toggleFAQ(btn) {
                    var item = btn.parentElement;
                    var wasActive = item.classList.contains('active');
                    document.querySelectorAll('.faq-item').forEach(function (el) { el.classList.remove('active'); });
                    if (!wasActive) item.classList.add('active');
                }

                function scrollToFAQ() {
                    document.getElementById('faqSection').scrollIntoView({ behavior: 'smooth', block: 'start' });
                }

                function filterFAQ() {
                    var query = document.getElementById('searchInput').value.toLowerCase();
                    document.querySelectorAll('.faq-item').forEach(function (item) {
                        var text = item.textContent.toLowerCase();
                        item.style.display = text.includes(query) ? 'block' : 'none';
                    });
                }
            </script>
        </body>

        </html>