<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DevOps Gear — Premium Shop</title>
    
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Outfit:wght@400;600;800&display=swap" rel="stylesheet">
    
    <!-- FontAwesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --bg-gradient: linear-gradient(135deg, #0b0f19 0%, #111827 50%, #1e1b4b 100%);
            --glass-bg: rgba(255, 255, 255, 0.03);
            --glass-border: rgba(255, 255, 255, 0.08);
            --glass-hover-border: rgba(255, 255, 255, 0.18);
            --accent-primary: #6366f1; /* Indigo */
            --accent-secondary: #ec4899; /* Pink */
            --accent-glow: rgba(99, 102, 241, 0.45);
            --text-main: #f3f4f6;
            --text-muted: #9ca3af;
            --card-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Inter', sans-serif;
            -webkit-font-smoothing: antialiased;
        }

        body {
            background: var(--bg-gradient);
            color: var(--text-main);
            min-height: 100vh;
            overflow-x: hidden;
            display: flex;
            flex-direction: column;
        }

        /* Scrollbar styling */
        ::-webkit-scrollbar {
            width: 8px;
        }
        ::-webkit-scrollbar-track {
            background: #0f172a;
        }
        ::-webkit-scrollbar-thumb {
            background: #334155;
            border-radius: 4px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #475569;
        }

        header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(11, 15, 25, 0.7);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--glass-border);
            padding: 1.25rem 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-family: 'Outfit', sans-serif;
            font-size: 1.5rem;
            font-weight: 800;
            background: linear-gradient(to right, #818cf8, #f472b6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            text-decoration: none;
        }

        .nav-cart-btn {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            color: var(--text-main);
            padding: 0.6rem 1.25rem;
            border-radius: 9999px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            font-size: 0.95rem;
            font-weight: 500;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
        }

        .nav-cart-btn:hover {
            background: rgba(255, 255, 255, 0.08);
            border-color: var(--glass-hover-border);
            box-shadow: 0 0 15px rgba(255, 255, 255, 0.05);
            transform: translateY(-2px);
        }

        .cart-badge {
            background: linear-gradient(135deg, var(--accent-primary) 0%, var(--accent-secondary) 100%);
            color: white;
            font-size: 0.75rem;
            font-weight: bold;
            padding: 0.15rem 0.5rem;
            border-radius: 9999px;
            box-shadow: 0 0 8px var(--accent-glow);
            transition: transform 0.3s ease;
        }

        .cart-badge.bounce {
            animation: bounce 0.4s ease;
        }

        @keyframes bounce {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.3); }
        }

        main {
            flex: 1;
            padding: 3rem 5%;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
        }

        .hero {
            text-align: center;
            margin-bottom: 3.5rem;
            animation: fadeIn 0.8s ease-out;
        }

        .hero h1 {
            font-family: 'Outfit', sans-serif;
            font-size: 3rem;
            font-weight: 800;
            margin-bottom: 0.75rem;
            letter-spacing: -0.025em;
        }

        .hero h1 span {
            background: linear-gradient(to right, #6366f1, #a855f7, #ec4899);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero p {
            color: var(--text-muted);
            font-size: 1.15rem;
            max-width: 600px;
            margin: 0 auto;
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2rem;
            animation: slideUp 0.8s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .product-card {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            border-radius: 16px;
            padding: 1.5rem;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
            position: relative;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            backdrop-filter: blur(16px);
        }

        .product-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(99, 102, 241, 0.05) 0%, rgba(236, 72, 153, 0.05) 100%);
            opacity: 0;
            transition: opacity 0.4s ease;
            z-index: 0;
        }

        .product-card:hover {
            transform: translateY(-8px);
            border-color: var(--glass-hover-border);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.5), 0 0 20px rgba(99, 102, 241, 0.1);
        }

        .product-card:hover::before {
            opacity: 1;
        }

        .product-image-container {
            height: 160px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1.5rem;
            font-size: 4.5rem;
            position: relative;
            z-index: 1;
        }

        .product-image-container i {
            filter: drop-shadow(0 8px 16px rgba(0,0,0,0.3));
            transition: transform 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .product-card:hover .product-image-container i {
            transform: scale(1.15) rotate(5deg);
        }

        .product-info {
            position: relative;
            z-index: 1;
        }

        .product-title {
            font-family: 'Outfit', sans-serif;
            font-size: 1.25rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        .product-desc {
            color: var(--text-muted);
            font-size: 0.875rem;
            line-height: 1.4;
            margin-bottom: 1rem;
            height: 60px;
            overflow: hidden;
        }

        .product-rating {
            color: #fbbf24;
            font-size: 0.85rem;
            margin-bottom: 1.25rem;
            display: flex;
            align-items: center;
            gap: 0.25rem;
        }

        .product-rating span {
            color: var(--text-muted);
            margin-left: 0.25rem;
        }

        .product-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: auto;
            position: relative;
            z-index: 1;
        }

        .product-price {
            font-family: 'Outfit', sans-serif;
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--text-main);
        }

        .add-to-cart-btn {
            background: linear-gradient(135deg, var(--accent-primary) 0%, #4f46e5 100%);
            border: none;
            color: white;
            padding: 0.65rem 1.2rem;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
        }

        .add-to-cart-btn:hover {
            filter: brightness(1.1);
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(99, 102, 241, 0.45);
        }

        .add-to-cart-btn:active {
            transform: translateY(0);
        }

        /* Shopping Cart Sidebar */
        .cart-sidebar {
            position: fixed;
            top: 0;
            right: -420px;
            width: 420px;
            height: 100%;
            background: rgba(11, 15, 25, 0.85);
            backdrop-filter: blur(24px);
            border-left: 1px solid var(--glass-border);
            box-shadow: -10px 0 30px rgba(0, 0, 0, 0.5);
            z-index: 200;
            display: flex;
            flex-direction: column;
            transition: right 0.4s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .cart-sidebar.open {
            right: 0;
        }

        .cart-header {
            padding: 1.5rem;
            border-bottom: 1px solid var(--glass-border);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .cart-header h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 1.4rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .close-cart-btn {
            background: none;
            border: none;
            color: var(--text-main);
            font-size: 1.25rem;
            cursor: pointer;
            transition: color 0.2s;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .close-cart-btn:hover {
            background: rgba(255, 255, 255, 0.05);
            color: var(--accent-secondary);
        }

        .cart-items-container {
            flex: 1;
            overflow-y: auto;
            padding: 1.5rem;
            display: flex;
            flex-direction: column;
            gap: 1.25rem;
        }

        .cart-empty-message {
            text-align: center;
            color: var(--text-muted);
            margin: auto;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 1rem;
        }

        .cart-empty-message i {
            font-size: 3rem;
            opacity: 0.5;
        }

        .cart-item {
            display: flex;
            gap: 1rem;
            background: rgba(255, 255, 255, 0.02);
            border: 1px solid var(--glass-border);
            border-radius: 12px;
            padding: 0.75rem;
            align-items: center;
            animation: fadeIn 0.3s ease;
        }

        .cart-item-icon {
            font-size: 2rem;
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(255, 255, 255, 0.03);
            border-radius: 8px;
        }

        .cart-item-details {
            flex: 1;
        }

        .cart-item-title {
            font-size: 0.95rem;
            font-weight: 600;
            margin-bottom: 0.25rem;
        }

        .cart-item-price {
            font-size: 0.9rem;
            color: var(--text-muted);
        }

        .cart-item-controls {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-top: 0.5rem;
        }

        .qty-btn {
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--glass-border);
            color: var(--text-main);
            width: 24px;
            height: 24px;
            border-radius: 6px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.75rem;
            transition: all 0.2s;
        }

        .qty-btn:hover {
            background: rgba(255,255,255,0.12);
            border-color: var(--text-muted);
        }

        .qty-val {
            font-size: 0.875rem;
            width: 20px;
            text-align: center;
        }

        .remove-item-btn {
            background: none;
            border: none;
            color: #ef4444;
            cursor: pointer;
            font-size: 0.9rem;
            transition: transform 0.2s;
            margin-left: auto;
            padding: 0.25rem;
        }

        .remove-item-btn:hover {
            transform: scale(1.15);
        }

        .cart-footer {
            padding: 1.5rem;
            border-top: 1px solid var(--glass-border);
            background: rgba(11, 15, 25, 0.95);
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .promo-section {
            display: flex;
            gap: 0.5rem;
            margin-bottom: 0.5rem;
        }

        .promo-input {
            flex: 1;
            background: rgba(255,255,255,0.03);
            border: 1px solid var(--glass-border);
            border-radius: 8px;
            padding: 0.5rem 0.75rem;
            color: var(--text-main);
            font-size: 0.85rem;
            outline: none;
            transition: border-color 0.2s;
        }

        .promo-input:focus {
            border-color: var(--accent-primary);
        }

        .promo-btn {
            background: rgba(255,255,255,0.08);
            border: 1px solid var(--glass-border);
            color: var(--text-main);
            padding: 0.5rem 1rem;
            border-radius: 8px;
            font-size: 0.85rem;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.2s;
        }

        .promo-btn:hover {
            background: var(--accent-primary);
            border-color: var(--accent-primary);
        }

        .promo-message {
            font-size: 0.75rem;
            display: none;
            animation: fadeIn 0.3s ease;
        }

        .promo-message.success {
            color: #10b981;
        }

        .promo-message.error {
            color: #ef4444;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            font-size: 0.9rem;
            color: var(--text-muted);
        }

        .summary-row.discount-row {
            color: #10b981;
            display: none;
        }

        .summary-row.total-row {
            font-family: 'Outfit', sans-serif;
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--text-main);
            border-top: 1px solid var(--glass-border);
            padding-top: 0.75rem;
            margin-top: 0.25rem;
        }

        .checkout-btn {
            background: linear-gradient(135deg, var(--accent-primary) 0%, var(--accent-secondary) 100%);
            border: none;
            color: white;
            padding: 0.9rem;
            border-radius: 12px;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            text-align: center;
            box-shadow: 0 8px 24px rgba(99, 102, 241, 0.35);
        }

        .checkout-btn:hover {
            filter: brightness(1.05);
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(99, 102, 241, 0.5);
        }

        .checkout-btn:disabled {
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--glass-border);
            color: var(--text-muted);
            box-shadow: none;
            cursor: not-allowed;
            transform: none;
        }

        /* Overlay Background */
        .sidebar-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(4px);
            z-index: 150;
            display: none;
            animation: fadeIn 0.3s ease;
        }

        .sidebar-overlay.open {
            display: block;
        }

        /* Checkout Modal */
        .modal {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) scale(0.9);
            width: 90%;
            max-width: 440px;
            background: rgba(15, 23, 42, 0.95);
            backdrop-filter: blur(24px);
            border: 1px solid var(--glass-border);
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            padding: 2.5rem;
            z-index: 300;
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        .modal.open {
            opacity: 1;
            visibility: visible;
            transform: translate(-50%, -50%) scale(1);
        }

        .modal-success-icon {
            font-size: 4rem;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1.5rem;
            filter: drop-shadow(0 0 10px rgba(16,185,129,0.3));
        }

        .modal h3 {
            font-family: 'Outfit', sans-serif;
            font-size: 1.6rem;
            font-weight: 700;
            margin-bottom: 0.75rem;
        }

        .modal p {
            color: var(--text-muted);
            font-size: 0.95rem;
            line-height: 1.5;
            margin-bottom: 2rem;
        }

        .modal-btn {
            background: var(--glass-bg);
            border: 1px solid var(--glass-border);
            color: var(--text-main);
            padding: 0.75rem 2rem;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
            width: 100%;
        }

        .modal-btn:hover {
            background: rgba(255, 255, 255, 0.08);
            border-color: var(--text-muted);
        }

        footer {
            border-top: 1px solid var(--glass-border);
            padding: 2rem;
            text-align: center;
            color: var(--text-muted);
            font-size: 0.85rem;
            background: rgba(11, 15, 25, 0.5);
            margin-top: auto;
        }

        footer a {
            color: var(--accent-primary);
            text-decoration: none;
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <!-- Header / Nav -->
    <header>
        <a href="#" class="logo">
            <i class="fa-solid fa-cubes-stacked"></i> DevOps Gear
        </a>
        <button class="nav-cart-btn" onclick="toggleCart()">
            <i class="fa-solid fa-shopping-bag"></i> My Cart
            <span class="cart-badge" id="cart-badge">0</span>
        </button>
    </header>

    <!-- Main Content -->
    <main>
        <div class="hero">
            <h1>Upgrade Your <span>DevOps Toolkit</span></h1>
            <p>Premium developer apparel, containerized coffee mugs, and automation setup tools built for speed and uptime.</p>
        </div>

        <!-- Product Grid -->
        <div class="product-grid" id="product-grid">
            <!-- Product 1 -->
            <div class="product-card">
                <div class="product-image-container">
                    <i class="fa-solid fa-mug-hot" style="color: #38bdf8;"></i>
                </div>
                <div class="product-info">
                    <h3 class="product-title">Docker Coffee Mug</h3>
                    <p class="product-desc">Keep your microservices and caffeine hot. Fully leak-proof and isolated.</p>
                    <div class="product-rating">
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star-half-stroke"></i>
                        <span>(4.8)</span>
                    </div>
                </div>
                <div class="product-footer">
                    <span class="product-price">$19.99</span>
                    <button class="add-to-cart-btn" onclick="addToCart(1, 'Docker Coffee Mug', 19.99, 'fa-mug-hot', '#38bdf8')">
                        <i class="fa-solid fa-plus"></i> Add to Cart
                    </button>
                </div>
            </div>

            <!-- Product 2 -->
            <div class="product-card">
                <div class="product-image-container">
                    <i class="fa-solid fa-shirt" style="color: #ec4899;"></i>
                </div>
                <div class="product-info">
                    <h3 class="product-title">Git Commit T-Shirt</h3>
                    <p class="product-desc">Ultra-soft tee featuring the ultimate developer pipeline: Eat. Sleep. Commit. Push. Repeat.</p>
                    <div class="product-rating">
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <span>(5.0)</span>
                    </div>
                </div>
                <div class="product-footer">
                    <span class="product-price">$24.99</span>
                    <button class="add-to-cart-btn" onclick="addToCart(2, 'Git Commit T-Shirt', 24.99, 'fa-shirt', '#ec4899')">
                        <i class="fa-solid fa-plus"></i> Add to Cart
                    </button>
                </div>
            </div>

            <!-- Product 3 -->
            <div class="product-card">
                <div class="product-image-container">
                    <i class="fa-solid fa-graduation-cap" style="color: #fbbf24;"></i>
                </div>
                <div class="product-info">
                    <h3 class="product-title">Jenkins Butler Hat</h3>
                    <p class="product-desc">A professional hat matching the mascot of automation. Guarantees 99.9% uptime.</p>
                    <div class="product-rating">
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-regular fa-star"></i>
                        <span>(4.1)</span>
                    </div>
                </div>
                <div class="product-footer">
                    <span class="product-price">$14.99</span>
                    <button class="add-to-cart-btn" onclick="addToCart(3, 'Jenkins Butler Hat', 14.99, 'fa-graduation-cap', '#fbbf24')">
                        <i class="fa-solid fa-plus"></i> Add to Cart
                    </button>
                </div>
            </div>

            <!-- Product 4 -->
            <div class="product-card">
                <div class="product-image-container">
                    <i class="fa-solid fa-keyboard" style="color: #10b981;"></i>
                </div>
                <div class="product-info">
                    <h3 class="product-title">K8s Mech Keyboard</h3>
                    <p class="product-desc">Hot-swappable tactile switches customized for running kubectl commands efficiently.</p>
                    <div class="product-rating">
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <i class="fa-solid fa-star"></i>
                        <span>(4.9)</span>
                    </div>
                </div>
                <div class="product-footer">
                    <span class="product-price">$129.99</span>
                    <button class="add-to-cart-btn" onclick="addToCart(4, 'K8s Mech Keyboard', 129.99, 'fa-keyboard', '#10b981')">
                        <i class="fa-solid fa-plus"></i> Add to Cart
                    </button>
                </div>
            </div>
        </div>
    </main>

    <!-- Sidebar Cart Overlay -->
    <div class="sidebar-overlay" id="sidebar-overlay" onclick="toggleCart()"></div>

    <!-- Sidebar Cart -->
    <div class="cart-sidebar" id="cart-sidebar">
        <div class="cart-header">
            <h2><i class="fa-solid fa-shopping-basket"></i> Shopping Cart</h2>
            <button class="close-cart-btn" onclick="toggleCart()"><i class="fa-solid fa-xmark"></i></button>
        </div>

        <!-- Scrollable items -->
        <div class="cart-items-container" id="cart-items-container">
            <div class="cart-empty-message">
                <i class="fa-solid fa-ghost"></i>
                <p>Your cart is empty.</p>
            </div>
        </div>

        <!-- Static footer with totals -->
        <div class="cart-footer">
            <div class="promo-section">
                <input type="text" class="promo-input" id="promo-input" placeholder="Promo code (e.g. DEVOPS20)">
                <button class="promo-btn" onclick="applyPromo()">Apply</button>
            </div>
            <div id="promo-message" class="promo-message"></div>

            <div class="summary-row">
                <span>Subtotal</span>
                <span id="summary-subtotal">$0.00</span>
            </div>
            <div class="summary-row discount-row" id="summary-discount-row">
                <span>Discount (20%)</span>
                <span id="summary-discount">-$0.00</span>
            </div>
            <div class="summary-row">
                <span>Est. Tax (8%)</span>
                <span id="summary-tax">$0.00</span>
            </div>
            <div class="summary-row total-row">
                <span>Total</span>
                <span id="summary-total">$0.00</span>
            </div>

            <button class="checkout-btn" id="checkout-btn" disabled onclick="checkout()">
                Proceed to Checkout
            </button>
        </div>
    </div>

    <!-- Checkout Success Modal -->
    <div class="modal" id="checkout-modal">
        <i class="fa-solid fa-circle-check modal-success-icon"></i>
        <h3>Order Deployed!</h3>
        <p>Your DevOps gear is packaging and shipping. A delivery pipeline has been initiated with high availability.</p>
        <button class="modal-btn" onclick="closeModal()">Great!</button>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2026 DevOps Gear. Deployed automatically via Jenkins & Tomcat.</p>
    </footer>

    <!-- JavaScript Logic -->
    <script>
        // Shopping cart state
        let cart = [];
        let discountActive = false;
        const discountRate = 0.20; // 20%
        const taxRate = 0.08; // 8%

        function toggleCart() {
            document.getElementById('cart-sidebar').classList.toggle('open');
            document.getElementById('sidebar-overlay').classList.toggle('open');
        }

        function addToCart(id, name, price, iconClass, iconColor) {
            // Check if item already exists in cart
            const existingIndex = cart.findIndex(item => item.id === id);

            if (existingIndex > -1) {
                cart[existingIndex].quantity += 1;
            } else {
                cart.push({
                    id: id,
                    name: name,
                    price: price,
                    iconClass: iconClass,
                    iconColor: iconColor,
                    quantity: 1
                });
            }

            updateCartUI();
            triggerBadgeAnimation();
        }

        function changeQuantity(id, amount) {
            const index = cart.findIndex(item => item.id === id);
            if (index > -1) {
                cart[index].quantity += amount;
                if (cart[index].quantity <= 0) {
                    cart.splice(index, 1);
                }
                updateCartUI();
            }
        }

        function removeItem(id) {
            cart = cart.filter(item => item.id !== id);
            updateCartUI();
        }

        function triggerBadgeAnimation() {
            const badge = document.getElementById('cart-badge');
            badge.classList.add('bounce');
            setTimeout(() => {
                badge.classList.remove('bounce');
            }, 400);
        }

        function updateCartUI() {
            const container = document.getElementById('cart-items-container');
            const checkoutBtn = document.getElementById('checkout-btn');
            const totalCount = cart.reduce((acc, item) => acc + item.quantity, 0);

            // Update badge count
            document.getElementById('cart-badge').innerText = totalCount;

            if (cart.length === 0) {
                container.innerHTML = `
                    <div class="cart-empty-message">
                        <i class="fa-solid fa-ghost"></i>
                        <p>Your cart is empty.</p>
                    </div>
                `;
                checkoutBtn.disabled = true;
                
                // Clear inputs
                document.getElementById('summary-subtotal').innerText = '$0.00';
                document.getElementById('summary-tax').innerText = '$0.00';
                document.getElementById('summary-total').innerText = '$0.00';
                document.getElementById('summary-discount-row').style.display = 'none';
                return;
            }

            checkoutBtn.disabled = false;

            // Render list
            container.innerHTML = cart.map(item => `
                <div class="cart-item">
                    <div class="cart-item-icon">
                        <i class="fa-solid ${item.iconClass}" style="color: ${item.iconColor};"></i>
                    </div>
                    <div class="cart-item-details">
                        <div class="cart-item-title">${item.name}</div>
                        <div class="cart-item-price">$${item.price.toFixed(2)} each</div>
                        <div class="cart-item-controls">
                            <button class="qty-btn" onclick="changeQuantity(${item.id}, -1)"><i class="fa-solid fa-minus"></i></button>
                            <span class="qty-val">${item.quantity}</span>
                            <button class="qty-btn" onclick="changeQuantity(${item.id}, 1)"><i class="fa-solid fa-plus"></i></button>
                        </div>
                    </div>
                    <button class="remove-item-btn" onclick="removeItem(${item.id})">
                        <i class="fa-solid fa-trash-can"></i>
                    </button>
                </div>
            `).join('');

            // Calculate pricing
            const subtotal = cart.reduce((acc, item) => acc + (item.price * item.quantity), 0);
            let discountAmount = 0;

            if (discountActive) {
                discountAmount = subtotal * discountRate;
                document.getElementById('summary-discount').innerText = `-$${discountAmount.toFixed(2)}`;
                document.getElementById('summary-discount-row').style.display = 'flex';
            } else {
                document.getElementById('summary-discount-row').style.display = 'none';
            }

            const taxableAmount = subtotal - discountAmount;
            const tax = taxableAmount * taxRate;
            const total = taxableAmount + tax;

            // Update UI elements
            document.getElementById('summary-subtotal').innerText = `$${subtotal.toFixed(2)}`;
            document.getElementById('summary-tax').innerText = `$${tax.toFixed(2)}`;
            document.getElementById('summary-total').innerText = `$${total.toFixed(2)}`;
        }

        function applyPromo() {
            const code = document.getElementById('promo-input').value.trim().toUpperCase();
            const msgElement = document.getElementById('promo-message');

            msgElement.style.display = 'block';

            if (code === 'DEVOPS20') {
                discountActive = true;
                msgElement.innerText = 'Promo code applied! 20% discount added.';
                msgElement.className = 'promo-message success';
                updateCartUI();
            } else if (code === '') {
                discountActive = false;
                msgElement.style.display = 'none';
                updateCartUI();
            } else {
                discountActive = false;
                msgElement.innerText = 'Invalid promo code.';
                msgElement.className = 'promo-message error';
                updateCartUI();
            }
        }

        function checkout() {
            toggleCart();
            // Open confirmation modal
            document.getElementById('checkout-modal').classList.add('open');
            
            // Clear cart
            cart = [];
            discountActive = false;
            document.getElementById('promo-input').value = '';
            document.getElementById('promo-message').style.display = 'none';
            updateCartUI();
        }

        function closeModal() {
            document.getElementById('checkout-modal').classList.remove('open');
        }
    </script>
</body>
</html>
