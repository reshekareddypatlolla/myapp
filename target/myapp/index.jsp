<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DevOps Express | Swiggy Delivery</title>
    
    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Golos+Text:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --swiggy-orange: #fc8019;
            --swiggy-black: #282c3f;
            --swiggy-gray: #686b78;
            --swiggy-border: #e9ecef;
            --swiggy-light-bg: #f8f9fa;
            --swiggy-green: #60b246;
            --swiggy-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
            --font-main: 'Golos Text', sans-serif;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: var(--font-main);
        }

        body {
            background-color: #ffffff;
            color: var(--swiggy-black);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Header Navigation */
        header {
            position: sticky;
            top: 0;
            z-index: 1000;
            background: #ffffff;
            box-shadow: 0 15px 40px -20px rgba(40, 44, 63, 0.15);
            padding: 0 10%;
            height: 80px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 2rem;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            text-decoration: none;
            color: var(--swiggy-orange);
            font-weight: 800;
            font-size: 1.5rem;
            transition: transform 0.2s ease;
        }

        .logo:hover {
            transform: scale(1.02);
        }

        .logo i {
            font-size: 2rem;
        }

        .location-container {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 0.85rem;
            color: var(--swiggy-gray);
        }

        .location-container strong {
            color: var(--swiggy-black);
            border-bottom: 2px solid var(--swiggy-black);
            padding-bottom: 2px;
        }

        .nav-links {
            display: flex;
            list-style: none;
            gap: 3rem;
            align-items: center;
        }

        .nav-links li a {
            text-decoration: none;
            color: var(--swiggy-black);
            font-weight: 600;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 0.6rem;
            transition: color 0.2s;
        }

        .nav-links li a:hover {
            color: var(--swiggy-orange);
        }

        .nav-cart-badge {
            background-color: var(--swiggy-orange);
            color: #ffffff;
            font-size: 0.75rem;
            padding: 0.15rem 0.4rem;
            border-radius: 4px;
            font-weight: 700;
        }

        /* Banner Section */
        .restaurant-header {
            background-color: #111422;
            color: #ffffff;
            padding: 3rem 10% 2.5rem;
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
        }

        .restaurant-info h1 {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            letter-spacing: -0.5px;
        }

        .restaurant-info p {
            color: #a9abb3;
            font-size: 0.95rem;
            margin-bottom: 0.25rem;
        }

        .restaurant-stats {
            display: flex;
            gap: 2.5rem;
            align-items: center;
        }

        .stat-box {
            display: flex;
            flex-direction: column;
            gap: 0.25rem;
        }

        .stat-value {
            font-weight: 700;
            font-size: 1.1rem;
            display: flex;
            align-items: center;
            gap: 0.3rem;
        }

        .stat-value i {
            color: var(--swiggy-green);
        }

        .stat-label {
            color: #a9abb3;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Main Container layout */
        .menu-container {
            display: flex;
            padding: 2.5rem 10%;
            gap: 3rem;
            background-color: #ffffff;
            flex: 1;
        }

        /* Left Category Sidebar */
        .category-sidebar {
            width: 20%;
            position: sticky;
            top: 110px;
            height: fit-content;
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            border-right: 1px solid var(--swiggy-border);
            padding-right: 2rem;
        }

        .category-link {
            text-decoration: none;
            color: var(--swiggy-black);
            font-weight: 500;
            font-size: 0.95rem;
            padding: 0.75rem 0;
            width: 100%;
            text-align: right;
            transition: all 0.2s;
            cursor: pointer;
            user-select: none;
        }

        .category-link:hover, .category-link.active {
            color: var(--swiggy-orange);
            font-weight: 700;
        }

        /* Middle Item Listing Column */
        .items-column {
            width: 50%;
            display: flex;
            flex-direction: column;
            gap: 3rem;
        }

        .category-section-title {
            font-size: 1.4rem;
            font-weight: 800;
            padding-bottom: 0.75rem;
            border-bottom: 2px solid var(--swiggy-black);
            margin-bottom: 1.5rem;
            margin-top: 1rem;
        }

        .menu-item-card {
            display: flex;
            justify-content: space-between;
            padding: 1.5rem 0;
            border-bottom: 1px solid var(--swiggy-border);
            gap: 1.5rem;
        }

        .item-details {
            flex: 1;
        }

        /* Veg / Non-Veg style indicator */
        .category-indicator {
            width: 16px;
            height: 16px;
            border: 2px solid var(--swiggy-green);
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 3px;
            margin-bottom: 0.5rem;
        }

        .category-indicator.hardware {
            border-color: #ef4444;
        }

        .indicator-dot {
            width: 8px;
            height: 8px;
            background-color: var(--swiggy-green);
            border-radius: 50%;
        }

        .category-indicator.hardware .indicator-dot {
            background-color: #ef4444;
        }

        .item-name {
            font-size: 1.15rem;
            font-weight: 600;
            margin-bottom: 0.25rem;
        }

        .item-price {
            font-size: 1rem;
            font-weight: 500;
            margin-bottom: 0.5rem;
        }

        .item-rating {
            font-size: 0.8rem;
            color: var(--swiggy-orange);
            display: flex;
            align-items: center;
            gap: 0.25rem;
            margin-bottom: 0.75rem;
        }

        .item-description {
            font-size: 0.85rem;
            color: var(--swiggy-gray);
            line-height: 1.5;
        }

        /* Right Image box and Add Button */
        .item-media {
            position: relative;
            width: 120px;
            height: 120px;
            background-color: var(--swiggy-light-bg);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
            border: 1px solid var(--swiggy-border);
        }

        /* Swiggy ADD button */
        .swiggy-add-btn {
            position: absolute;
            bottom: -15px;
            left: 50%;
            transform: translateX(-50%);
            background-color: #ffffff;
            border: 1px solid var(--swiggy-border);
            box-shadow: 0 3px 8px rgba(0,0,0,0.12);
            color: var(--swiggy-green);
            font-weight: 800;
            padding: 0.45rem 1.4rem;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease-out;
            min-width: 95px;
            user-select: none;
        }

        .swiggy-add-btn:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.16);
            transform: translateX(-50%) translateY(-1px);
        }

        /* Active Qty Selector Button */
        .swiggy-qty-btn {
            position: absolute;
            bottom: -15px;
            left: 50%;
            transform: translateX(-50%);
            background-color: var(--swiggy-green);
            border: 1px solid var(--swiggy-green);
            box-shadow: 0 3px 8px rgba(0,0,0,0.12);
            color: #ffffff;
            font-weight: 800;
            padding: 0.45rem 0.75rem;
            border-radius: 6px;
            font-size: 0.85rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 0.8rem;
            min-width: 95px;
            user-select: none;
        }

        .swiggy-qty-btn span {
            cursor: pointer;
            padding: 0 0.4rem;
            font-size: 1rem;
            display: inline-block;
            transition: transform 0.1s;
        }

        .swiggy-qty-btn span:active {
            transform: scale(1.3);
        }

        .swiggy-qty-val {
            font-size: 0.85rem;
            font-weight: 700;
        }

        /* Right Cart/Checkout Column */
        .cart-column {
            width: 30%;
            position: sticky;
            top: 110px;
            height: fit-content;
            max-height: calc(100vh - 140px);
            display: flex;
            flex-direction: column;
            background: #ffffff;
            border: 1px solid var(--swiggy-border);
            border-radius: 12px;
            box-shadow: var(--swiggy-shadow);
            padding: 1.5rem;
            overflow-y: auto;
        }

        .cart-title {
            font-size: 1.25rem;
            font-weight: 700;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--swiggy-border);
            margin-bottom: 1.25rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .basket-empty {
            text-align: center;
            padding: 3rem 1rem;
            color: var(--swiggy-gray);
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 1rem;
        }

        .basket-empty i {
            font-size: 3rem;
            opacity: 0.3;
        }

        .basket-items {
            display: flex;
            flex-direction: column;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .basket-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 0.9rem;
        }

        .basket-item-info {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            width: 50%;
        }

        .basket-item-controls {
            display: flex;
            align-items: center;
            border: 1px solid var(--swiggy-border);
            border-radius: 4px;
            padding: 0.2rem 0.5rem;
            gap: 0.6rem;
            font-weight: 700;
            color: var(--swiggy-green);
            user-select: none;
        }

        .basket-item-controls span {
            cursor: pointer;
            font-size: 0.85rem;
            padding: 0 0.2rem;
        }

        .basket-item-price {
            font-weight: 600;
            width: 25%;
            text-align: right;
        }

        /* Billing Splittups */
        .bill-details {
            border-top: 1px solid var(--swiggy-border);
            padding-top: 1.25rem;
            display: flex;
            flex-direction: column;
            gap: 0.75rem;
            font-size: 0.85rem;
            color: var(--swiggy-gray);
            margin-bottom: 1.5rem;
        }

        .bill-row {
            display: flex;
            justify-content: space-between;
        }

        .bill-row.coupon-row {
            color: var(--swiggy-green);
            font-weight: 600;
            display: none;
        }

        .bill-row.to-pay {
            border-top: 1px solid var(--swiggy-border);
            padding-top: 0.75rem;
            color: var(--swiggy-black);
            font-weight: 800;
            font-size: 1rem;
        }

        .promo-container {
            display: flex;
            gap: 0.5rem;
            margin-bottom: 1rem;
        }

        .promo-box {
            flex: 1;
            border: 1px solid var(--swiggy-border);
            border-radius: 6px;
            padding: 0.45rem 0.75rem;
            outline: none;
            font-size: 0.8rem;
            text-transform: uppercase;
        }

        .promo-box:focus {
            border-color: var(--swiggy-orange);
        }

        .promo-btn {
            background-color: var(--swiggy-black);
            color: #ffffff;
            border: none;
            border-radius: 6px;
            padding: 0.45rem 1rem;
            cursor: pointer;
            font-weight: 700;
            font-size: 0.8rem;
            transition: background-color 0.2s;
        }

        .promo-btn:hover {
            background-color: var(--swiggy-orange);
        }

        .promo-status {
            font-size: 0.75rem;
            display: none;
            margin-bottom: 1rem;
            font-weight: 600;
        }

        .promo-status.success {
            color: var(--swiggy-green);
        }

        .promo-status.error {
            color: #ef4444;
        }

        .pay-btn {
            background-color: var(--swiggy-orange);
            color: #ffffff;
            border: none;
            width: 100%;
            padding: 0.9rem;
            border-radius: 8px;
            font-weight: 700;
            font-size: 0.95rem;
            text-transform: uppercase;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(252, 128, 25, 0.3);
            transition: background-color 0.2s, transform 0.1s;
        }

        .pay-btn:hover {
            background-color: #e26e10;
        }

        .pay-btn:active {
            transform: scale(0.98);
        }

        .pay-btn:disabled {
            background-color: #cbd5e1;
            color: #94a3b8;
            box-shadow: none;
            cursor: not-allowed;
        }

        /* Order Confirmation Overlay */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(40, 44, 63, 0.7);
            backdrop-filter: blur(4px);
            z-index: 2000;
            display: none;
            align-items: center;
            justify-content: center;
        }

        .modal-overlay.open {
            display: flex;
        }

        .success-modal {
            background: #ffffff;
            border-radius: 16px;
            width: 90%;
            max-width: 420px;
            padding: 2.5rem 2rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.25);
            text-align: center;
            animation: popUp 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        @keyframes popUp {
            from { transform: scale(0.85); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        .success-icon-container {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background-color: #e6f7ed;
            color: var(--swiggy-green);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            margin: 0 auto 1.5rem;
        }

        .success-modal h3 {
            font-size: 1.4rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .success-modal p {
            color: var(--swiggy-gray);
            font-size: 0.9rem;
            line-height: 1.5;
            margin-bottom: 2rem;
        }

        .success-modal button {
            background-color: var(--swiggy-orange);
            color: #ffffff;
            border: none;
            width: 100%;
            padding: 0.8rem;
            border-radius: 6px;
            font-weight: 700;
            cursor: pointer;
        }

        .success-modal button:hover {
            background-color: #e26e10;
        }

        /* Footer styling */
        footer {
            background-color: #0b0c10;
            color: #7e808c;
            padding: 3rem 10%;
            text-align: center;
            font-size: 0.85rem;
            margin-top: auto;
            border-top: 1px solid #1a1c24;
        }

        footer strong {
            color: #ffffff;
        }
    </style>
</head>
<body>

    <!-- Header Navigation -->
    <header>
        <div class="header-left">
            <a href="#" class="logo">
                <i class="fa-solid fa-truck-fast"></i> devops express
            </a>
            <div class="location-container">
                <i class="fa-solid fa-location-dot"></i>
                <span>Deliver to <strong>Cloud Workstation, Lab-1</strong></span>
            </div>
        </div>
        <ul class="nav-links">
            <li><a href="#"><i class="fa-solid fa-magnifying-glass"></i> Search</a></li>
            <li><a href="#"><i class="fa-solid fa-percent"></i> Offers</a></li>
            <li><a href="#"><i class="fa-solid fa-circle-question"></i> Help</a></li>
            <li><a href="#" onclick="focusCart()"><i class="fa-solid fa-basket-shopping"></i> Cart <span class="nav-cart-badge" id="nav-cart-badge">0</span></a></li>
        </ul>
    </header>

    <!-- Restaurant Brand Header -->
    <div class="restaurant-header">
        <div class="restaurant-info">
            <h1>DevOps Pipeline Diner</h1>
            <p>Developer Apparel • Automated Accessories • High-Uptime Keyboards</p>
            <p>Virtual Server Lab, Bengaluru | Delivery in 10-15 mins</p>
        </div>
        <div class="restaurant-stats">
            <div class="stat-box">
                <div class="stat-value"><i class="fa-solid fa-star"></i> 4.8</div>
                <div class="stat-label">500+ Ratings</div>
            </div>
            <div class="stat-box">
                <div class="stat-value">12 Mins</div>
                <div class="stat-label">Delivery Time</div>
            </div>
            <div class="stat-box">
                <div class="stat-value">$15</div>
                <div class="stat-label">Min. Order</div>
            </div>
        </div>
    </div>

    <!-- Main Menu layout -->
    <div class="menu-container">
        <!-- Sidebar Navigation (Sticky) -->
        <div class="category-sidebar">
            <a onclick="scrollToCategory('apparel')" class="category-link active" id="link-apparel">Developer Apparel</a>
            <a onclick="scrollToCategory('mugs')" class="category-link" id="link-mugs">Containerized Mugs</a>
            <a onclick="scrollToCategory('hardware')" class="category-link" id="link-hardware">Automation Hardware</a>
        </div>

        <!-- Middle Column: Product Listings -->
        <div class="items-column">
            
            <!-- Category: Apparel -->
            <div id="cat-apparel">
                <h2 class="category-section-title">Developer Apparel</h2>
                <div class="category-items-container" id="container-apparel"></div>
            </div>

            <!-- Category: Mugs -->
            <div id="cat-mugs">
                <h2 class="category-section-title">Containerized Mugs</h2>
                <div class="category-items-container" id="container-mugs"></div>
            </div>

            <!-- Category: Hardware -->
            <div id="cat-hardware">
                <h2 class="category-section-title">Automation Hardware</h2>
                <div class="category-items-container" id="container-hardware"></div>
            </div>

        </div>

        <!-- Right Column: Persistent Checkout Cart -->
        <div class="cart-column" id="cart-column">
            <h2 class="cart-title"><i class="fa-solid fa-cart-shopping"></i> Cart</h2>
            
            <div class="basket-empty" id="basket-empty">
                <i class="fa-solid fa-bag-shopping"></i>
                <h3>Cart Empty</h3>
                <p>Add items from the menu to build your pipeline order.</p>
            </div>

            <!-- Items list -->
            <div class="basket-items" id="basket-items" style="display:none;"></div>

            <!-- Promo Input -->
            <div id="basket-promo" style="display:none;">
                <div class="promo-container">
                    <input type="text" class="promo-box" id="promo-box" placeholder="Apply Promo (DEVOPS20)">
                    <button class="promo-btn" onclick="applyDiscount()">Apply</button>
                </div>
                <div class="promo-status" id="promo-status"></div>
            </div>

            <!-- Bill breakups -->
            <div class="bill-details" id="bill-details" style="display:none;">
                <div class="bill-row">
                    <span>Item Total</span>
                    <span id="bill-item-total">$0.00</span>
                </div>
                <div class="bill-row coupon-row" id="bill-coupon-row">
                    <span>Voucher (20% off)</span>
                    <span id="bill-coupon-value">-$0.00</span>
                </div>
                <div class="bill-row">
                    <span>Delivery Fee</span>
                    <span id="bill-delivery">$2.50</span>
                </div>
                <div class="bill-row">
                    <span>Platform Fee</span>
                    <span>$0.50</span>
                </div>
                <div class="bill-row">
                    <span>GST and Taxes (8%)</span>
                    <span id="bill-tax">$0.00</span>
                </div>
                <div class="bill-row to-pay">
                    <span>To Pay</span>
                    <span id="bill-total">$0.00</span>
                </div>
            </div>

            <!-- Checkout CTA -->
            <button class="pay-btn" id="pay-btn" disabled onclick="checkoutOrder()">
                Proceed to Checkout
            </button>
        </div>
    </div>

    <!-- Success Modal Overlay -->
    <div class="modal-overlay" id="modal-overlay">
        <div class="success-modal">
            <div class="success-icon-container">
                <i class="fa-solid fa-check"></i>
            </div>
            <h3>Order Deployed!</h3>
            <p>Your DevOps gear order has been received. Delivering to <strong>Cloud Workstation, Lab-1</strong> in 10-15 minutes.</p>
            <button onclick="closeModal()">Track Order</button>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p><strong>devops express</strong> &copy; 2026. Made with high availability. Built and deployed automatically via Jenkins.</p>
    </footer>

    <!-- Logic -->
    <script>
        // Structured Product Catalog
        const products = [
            {
                id: 1,
                name: 'Git Commit T-Shirt',
                price: 24.99,
                iconClass: 'fa-shirt',
                iconColor: '#ec4899',
                category: 'apparel',
                desc: 'Ultra-soft developer wear printed with: Eat. Sleep. Commit. Push. Repeat. High comfort cotton blend.',
                rating: '5.0'
            },
            {
                id: 2,
                name: 'Docker Coffee Mug',
                price: 19.99,
                iconClass: 'fa-mug-hot',
                iconColor: '#38bdf8',
                category: 'mugs',
                desc: 'Keep your hot java isolated. Durable ceramic mug designed for high availability and zero spills.',
                rating: '4.8'
            },
            {
                id: 3,
                name: 'Jenkins Butler Hat',
                price: 14.99,
                iconClass: 'fa-graduation-cap',
                iconColor: '#fbbf24',
                category: 'hardware',
                desc: 'A signature cap for automation specialists. Keeps your server cool and secure.',
                rating: '4.1'
            },
            {
                id: 4,
                name: 'K8s Mech Keyboard',
                price: 129.99,
                iconClass: 'fa-keyboard',
                iconColor: '#10b981',
                category: 'hardware',
                desc: 'Hot-swappable tactile switches. Custom shortcuts pre-configured for kubectl commands.',
                rating: '4.9'
            }
        ];

        let cart = [];
        let couponApplied = false;
        const discountRate = 0.20;
        const taxRate = 0.08;
        const deliveryFee = 2.50;
        const platformFee = 0.50;

        // Initialize Catalog display
        renderMenu();

        function renderMenu() {
            // Group and insert products dynamically
            const apparelContainer = document.getElementById('container-apparel');
            const mugsContainer = document.getElementById('container-mugs');
            const hardwareContainer = document.getElementById('container-hardware');

            apparelContainer.innerHTML = '';
            mugsContainer.innerHTML = '';
            hardwareContainer.innerHTML = '';

            products.forEach(p => {
                const cartItem = cart.find(item => item.id === p.id);
                const qty = cartItem ? cartItem.quantity : 0;
                
                // Construct add/qty overlay button
                let buttonHTML = '';
                if (qty === 0) {
                    buttonHTML = `<button class="swiggy-add-btn" onclick="addItem(${p.id})">Add</button>`;
                } else {
                    buttonHTML = `
                        <div class="swiggy-qty-btn">
                            <span onclick="decreaseQty(${p.id})">&#8722;</span>
                            <span class="swiggy-qty-val">${qty}</span>
                            <span onclick="increaseQty(${p.id})">&#43;</span>
                        </div>
                    `;
                }

                const itemHTML = `
                    <div class="menu-item-card">
                        <div class="item-details">
                            <div class="category-indicator ${p.category === 'hardware' ? 'hardware' : ''}">
                                <div class="indicator-dot"></div>
                            </div>
                            <h3 class="item-name">${p.name}</h3>
                            <div class="item-price">$${p.price.toFixed(2)}</div>
                            <div class="item-rating"><i class="fa-solid fa-star"></i> ${p.rating}</div>
                            <p class="item-description">${p.desc}</p>
                        </div>
                        <div class="item-media">
                            <i class="fa-solid ${p.iconClass}" style="color: ${p.iconColor};"></i>
                            ${buttonHTML}
                        </div>
                    </div>
                `;

                if (p.category === 'apparel') {
                    apparelContainer.insertAdjacentHTML('beforeend', itemHTML);
                } else if (p.category === 'mugs') {
                    mugsContainer.insertAdjacentHTML('beforeend', itemHTML);
                } else if (p.category === 'hardware') {
                    hardwareContainer.insertAdjacentHTML('beforeend', itemHTML);
                }
            });
        }

        function scrollToCategory(catId) {
            document.querySelectorAll('.category-link').forEach(link => link.classList.remove('active'));
            document.getElementById('link-' + catId).classList.add('active');

            const el = document.getElementById('cat-' + catId);
            const headerOffset = 100;
            const elementPosition = el.getBoundingClientRect().top;
            const offsetPosition = elementPosition + window.pageYOffset - headerOffset;
            
            window.scrollTo({
                top: offsetPosition,
                behavior: "smooth"
            });
        }

        // Active category linkage on scroll
        window.addEventListener('scroll', () => {
            const categories = ['apparel', 'mugs', 'hardware'];
            let current = 'apparel';

            for (const cat of categories) {
                const el = document.getElementById('cat-' + cat);
                const rect = el.getBoundingClientRect();
                if (rect.top <= 160) {
                    current = cat;
                }
            }

            document.querySelectorAll('.category-link').forEach(link => link.classList.remove('active'));
            document.getElementById('link-' + current).classList.add('active');
        });

        function focusCart() {
            document.getElementById('cart-column').scrollIntoView({ behavior: 'smooth' });
        }

        function addItem(id) {
            const product = products.find(p => p.id === id);
            if (!product) return;

            const index = cart.findIndex(item => item.id === id);
            if (index > -1) {
                cart[index].quantity += 1;
            } else {
                cart.push({
                    id: product.id,
                    name: product.name,
                    price: product.price,
                    iconClass: product.iconClass,
                    iconColor: product.iconColor,
                    quantity: 1
                });
            }
            updateCartState();
        }

        function decreaseQty(id) {
            const index = cart.findIndex(item => item.id === id);
            if (index > -1) {
                cart[index].quantity -= 1;
                if (cart[index].quantity <= 0) {
                    cart.splice(index, 1);
                }
                updateCartState();
            }
        }

        function increaseQty(id) {
            const index = cart.findIndex(item => item.id === id);
            if (index > -1) {
                cart[index].quantity += 1;
                updateCartState();
            }
        }

        function updateCartState() {
            // Render the items and buttons
            renderMenu();
            
            const emptyState = document.getElementById('basket-empty');
            const itemsList = document.getElementById('basket-items');
            const promoContainer = document.getElementById('basket-promo');
            const billDetails = document.getElementById('bill-details');
            const payBtn = document.getElementById('pay-btn');
            
            const totalQty = cart.reduce((sum, item) => sum + item.quantity, 0);
            document.getElementById('nav-cart-badge').innerText = totalQty;

            if (cart.length === 0) {
                emptyState.style.display = 'flex';
                itemsList.style.display = 'none';
                promoContainer.style.display = 'none';
                billDetails.style.display = 'none';
                payBtn.disabled = true;
                payBtn.innerText = 'Proceed to Checkout';
                return;
            }

            emptyState.style.display = 'none';
            itemsList.style.display = 'flex';
            promoContainer.style.display = 'flex';
            billDetails.style.display = 'flex';
            payBtn.disabled = false;

            // Render right side basket items
            itemsList.innerHTML = cart.map(item => `
                <div class="basket-item">
                    <div class="basket-item-info">
                        <i class="fa-solid ${item.iconClass}" style="color: ${item.iconColor}; margin-right: 0.5rem;"></i>
                        <span>${item.name}</span>
                    </div>
                    <div class="basket-item-controls">
                        <span onclick="decreaseQty(${item.id})">&#8722;</span>
                        <span>${item.quantity}</span>
                        <span onclick="increaseQty(${item.id})">&#43;</span>
                    </div>
                    <div class="basket-item-price">$${(item.price * item.quantity).toFixed(2)}</div>
                </div>
            `).join('');

            // Calculate billing details
            const subtotal = cart.reduce((sum, item) => sum + (item.price * item.quantity), 0);
            let discount = 0;

            if (couponApplied) {
                discount = subtotal * discountRate;
                document.getElementById('bill-coupon-value').innerText = `-$${discount.toFixed(2)}`;
                document.getElementById('bill-coupon-row').style.display = 'flex';
            } else {
                document.getElementById('bill-coupon-row').style.display = 'none';
            }

            const taxable = subtotal - discount;
            const tax = taxable * taxRate;
            const finalTotal = taxable + deliveryFee + platformFee + tax;

            document.getElementById('bill-item-total').innerText = `$${subtotal.toFixed(2)}`;
            document.getElementById('bill-tax').innerText = `$${tax.toFixed(2)}`;
            document.getElementById('bill-total').innerText = `$${finalTotal.toFixed(2)}`;
            payBtn.innerText = `Proceed to Pay $${finalTotal.toFixed(2)}`;
        }

        function applyDiscount() {
            const promoVal = document.getElementById('promo-box').value.trim().toUpperCase();
            const statusMsg = document.getElementById('promo-status');
            
            statusMsg.style.display = 'block';

            if (promoVal === 'DEVOPS20') {
                couponApplied = true;
                statusMsg.innerText = 'DEVOPS20 coupon applied! 20% discount added successfully.';
                statusMsg.className = 'promo-status success';
                updateCartState();
            } else if (promoVal === '') {
                couponApplied = false;
                statusMsg.style.display = 'none';
                updateCartState();
            } else {
                couponApplied = false;
                statusMsg.innerText = 'Invalid coupon code. Try DEVOPS20.';
                statusMsg.className = 'promo-status error';
                updateCartState();
            }
        }

        function checkoutOrder() {
            document.getElementById('modal-overlay').classList.add('open');
        }

        function closeModal() {
            document.getElementById('modal-overlay').classList.remove('open');
            // Reset state
            cart = [];
            couponApplied = false;
            document.getElementById('promo-box').value = '';
            document.getElementById('promo-status').style.display = 'none';
            updateCartState();
        }
    </script>
</body>
</html>
