<%@ page contentType="text/html;charset=UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Error — FeastExpress</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
            rel="stylesheet">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Inter', sans-serif;
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                background: linear-gradient(135deg, #FFF5F0 0%, #FFFBF5 100%);
            }

            .error-card {
                text-align: center;
                background: #fff;
                border-radius: 20px;
                padding: 3rem;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
                max-width: 440px;
                margin: 2rem;
            }

            .emoji {
                font-size: 4rem;
                margin-bottom: 1rem;
            }

            h1 {
                font-size: 1.5rem;
                font-weight: 800;
                color: #1A1A2E;
                margin-bottom: 0.5rem;
            }

            p {
                color: #6C757D;
                font-size: 0.95rem;
                margin-bottom: 1.5rem;
                line-height: 1.6;
            }

            .btn {
                display: inline-flex;
                align-items: center;
                gap: 6px;
                padding: 0.8rem 2rem;
                border-radius: 12px;
                font-weight: 700;
                font-size: 0.95rem;
                text-decoration: none;
                font-family: inherit;
                background: linear-gradient(135deg, #FF6B35, #E85D26);
                color: #fff;
                box-shadow: 0 4px 15px rgba(255, 107, 53, 0.3);
                transition: all 0.3s;
            }

            .btn:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(255, 107, 53, 0.4);
            }
        </style>
    </head>

    <body>
        <div class="error-card">
            <div class="emoji">😕</div>
            <h1>Something Went Wrong</h1>
            <p>${not empty errorMessage ? errorMessage : 'An unexpected error occurred. Please try again.'}</p>
            <a href="home.jsp" class="btn">🏠 Go Home</a>
        </div>
    </body>

    </html>