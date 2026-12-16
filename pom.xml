<!-- ========================================== -->
<!-- NexusShop - UI Version 3.0 (Friendly Mint) -->
<!-- ========================================== -->
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>NexusShop — Everyday Essentials & Tech</title>

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

    <style>
        /* ========== DESIGN TOKENS ========== */
        :root {
            --bg: #f8fafc;
            --bg-card: #ffffff;
            --primary: #0f172a;
            --primary-soft: #1e293b;
            --accent: #10b981;
            --accent-hover: #059669;
            --accent-soft: #ecfdf5;
            --muted: #64748b;
            --muted-light: #94a3b8;
            --surface: #e2e8f0;
            --warning: #f59e0b;
            --danger: #ef4444;
            --radius: 16px;
            --radius-sm: 10px;
            --shadow-sm: 0 1px 3px rgba(15,23,42,0.06);
            --shadow: 0 6px 24px rgba(15,23,42,0.06);
            --shadow-hover: 0 14px 36px rgba(16,185,129,0.14);
            --transition: 0.25s cubic-bezier(0.4, 0, 0.2, 1);
            --container: 1200px;
        }

        /* ========== RESET & BASE ========== */
        * { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; -webkit-text-size-adjust: 100%; }
        body {
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            background: var(--bg);
            color: var(--primary);
            line-height: 1.6;
            -webkit-font-smoothing: antialiased;
        }
        a { color: inherit; text-decoration: none; }
        img { display: block; max-width: 100%; }
        button { cursor: pointer; font-family: inherit; border: none; background: none; color: inherit; }
        input { font-family: inherit; }
        .container { width: 100%; max-width: var(--container); margin: 0 auto; padding: 0 20px; }

        /* Focus Accessibility */
        :focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; border-radius: 4px; }

        /* ========== BUTTONS ========== */
        .btn {
            display: inline-flex; align-items: center; justify-content: center; gap: 8px;
            padding: 12px 24px; border-radius: var(--radius-sm);
            font-weight: 600; font-size: 14px; transition: var(--transition);
            border: 2px solid transparent; white-space: nowrap;
        }
        .btn-primary { background: var(--accent); color: #fff; border-color: var(--accent); }
        .btn-primary:hover { background: var(--accent-hover); border-color: var(--accent-hover); transform: translateY(-2px); box-shadow: 0 8px 20px rgba(16,185,129,0.25); }
        .btn-ghost { background: rgba(255,255,255,0.12); color: #fff; border-color: rgba(255,255,255,0.25); backdrop-filter: blur(8px); }
        .btn-ghost:hover { background: rgba(255,255,255,0.22); border-color: rgba(255,255,255,0.45); }
        .btn-outline { background: transparent; color: var(--primary); border-color: var(--surface); }
        .btn-outline:hover { background: var(--primary); color: #fff; border-color: var(--primary); }

        /* ========== HEADER ========== */
        header {
            position: sticky; top: 0; z-index: 100;
            background: rgba(15, 23, 42, 0.96);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid rgba(255,255,255,0.06);
        }
        .header-inner { display: flex; align-items: center; justify-content: space-between; gap: 16px; padding: 14px 0; }
        .brand { display: flex; align-items: center; gap: 10px; font-family: 'Plus Jakarta Sans', sans-serif; font-weight: 800; font-size: 22px; color: #fff; letter-spacing: -0.5px; }
        .brand .accent { color: var(--accent); }
        .brand i { font-size: 22px; color: var(--accent); }

        nav.main-nav ul { display: flex; gap: 4px; list-style: none; align-items: center; }
        nav.main-nav li a { display: flex; align-items: center; gap: 6px; padding: 8px 14px; border-radius: var(--radius-sm); font-weight: 500; font-size: 14px; color: var(--muted-light); transition: var(--transition); }
        nav.main-nav li a:hover, nav.main-nav li a.active { background: rgba(255,255,255,0.1); color: #fff; }

        .header-actions { display: flex; align-items: center; gap: 8px; }
        .header-actions .icon-btn { width: 40px; height: 40px; display: grid; place-items: center; border-radius: 50%; font-size: 18px; color: var(--muted-light); transition: var(--transition); position: relative; }
        .header-actions .icon-btn:hover { background: rgba(255,255,255,0.12); color: #fff; }
        .cart-count { position: absolute; top: 2px; right: 2px; background: var(--accent); color: #fff; font-size: 11px; font-weight: 700; width: 18px; height: 18px; border-radius: 50%; display: grid; place-items: center; border: 2px solid var(--primary); }

        .search-wrap { display: flex; align-items: center; background: rgba(255,255,255,0.1); border-radius: var(--radius-sm); padding: 0 12px 0 14px; transition: var(--transition); border: 1px solid transparent; }
        .search-wrap:focus-within { border-color: var(--accent); background: rgba(255,255,255,0.16); }
        .search-wrap input { border: 0; background: transparent; outline: none; width: 180px; padding: 9px 0; font-size: 14px; color: #fff; }
        .search-wrap input::placeholder { color: var(--muted-light); }
        .search-wrap button { padding: 8px 0 8px 8px; color: var(--muted-light); transition: var(--transition); }
        .search-wrap button:hover { color: var(--accent); }

        .mobile-toggle { display: none; width: 40px; height: 40px; border-radius: var(--radius-sm); font-size: 18px; background: rgba(255,255,255,0.1); color: #fff; }
        #mobileMenu { display: none; background: var(--primary-soft); padding: 12px 0 20px; }
        #mobileMenu.open { display: block; }
        #mobileMenu ul { list-style: none; display: flex; flex-direction: column; gap: 4px; }
        #mobileMenu ul li a { display: flex; align-items: center; gap: 12px; padding: 12px 16px; border-radius: var(--radius-sm); font-weight: 500; color: var(--muted-light); }
        #mobileMenu ul li a:hover { background: rgba(255,255,255,0.06); color: #fff; }
        #mobileMenu ul li a i { width: 20px; color: var(--accent); }

        /* ========== HERO ========== */
        .hero { position: relative; display: flex; align-items: center; min-height: 500px; border-radius: var(--radius); overflow: hidden; margin: 24px auto 0; max-width: var(--container); background: var(--primary); }
        .hero::before { content: ''; position: absolute; inset: 0; background: url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1400&q=80') center/cover no-repeat; opacity: 0.38; z-index: 0; mix-blend-mode: overlay; }
        .hero::after { content: ''; position: absolute; inset: 0; background: linear-gradient(90deg, var(--primary) 10%, rgba(15,23,42,0.55) 100%); z-index: 0; }
        .hero .container { position: relative; z-index: 1; padding: 48px; }
        .hero .badge { display: inline-flex; align-items: center; gap: 6px; background: rgba(16,185,129,0.15); color: var(--accent); border: 1px solid rgba(16,185,129,0.3); padding: 6px 14px; border-radius: 999px; font-weight: 600; font-size: 12px; margin-bottom: 18px; }
        .hero h1 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 48px; font-weight: 800; color: #fff; line-height: 1.15; max-width: 600px; margin-bottom: 16px; }
        .hero p { color: var(--muted-light); font-size: 17px; max-width: 500px; margin-bottom: 28px; }
        .hero .actions { display: flex; gap: 12px; flex-wrap: wrap; }

        /* ========== SECTION ========== */
        .section { padding: 56px 0; }
        .section-header { display: flex; align-items: flex-end; justify-content: space-between; gap: 16px; margin-bottom: 32px; flex-wrap: wrap; }
        .section-header .title-group h2 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 28px; font-weight: 800; color: var(--primary); }
        .section-header .title-group p { color: var(--muted); margin-top: 4px; font-size: 14px; }
        .section-header .view-all { font-weight: 600; color: var(--accent-hover); display: inline-flex; align-items: center; gap: 6px; font-size: 14px; transition: var(--transition); }
        .section-header .view-all:hover { gap: 10px; color: var(--accent); }

        /* ========== CATEGORIES ========== */
        .categories-grid { display: grid; grid-template-columns: repeat(6, 1fr); gap: 16px; }
        .cat-card { background: var(--bg-card); border-radius: var(--radius); padding: 24px 16px; text-align: center; box-shadow: var(--shadow-sm); transition: var(--transition); cursor: pointer; border: 1px solid var(--surface); }
        .cat-card:hover { transform: translateY(-3px); box-shadow: var(--shadow-hover); border-color: var(--accent-soft); }
        .cat-card .icon-wrap { width: 52px; height: 52px; border-radius: 14px; background: var(--accent-soft); display: grid; place-items: center; margin: 0 auto 12px; font-size: 20px; color: var(--accent-hover); transition: var(--transition); }
        .cat-card:hover .icon-wrap { background: var(--accent); color: #fff; }
        .cat-card h4 { font-size: 14px; font-weight: 600; }
        .cat-card .count { font-size: 12px; color: var(--muted); margin-top: 2px; }

        /* ========== PRODUCTS ========== */
        .products-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
        .product-card { background: var(--bg-card); border-radius: var(--radius); overflow: hidden; box-shadow: var(--shadow-sm); transition: var(--transition); display: flex; flex-direction: column; border: 1px solid var(--surface); }
        .product-card:hover { transform: translateY(-5px); box-shadow: var(--shadow-hover); border-color: var(--accent-soft); }
        .product-card .img-wrap { position: relative; overflow: hidden; background: var(--bg); aspect-ratio: 1 / 1; }
        .product-card .img-wrap img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.45s ease; }
        .product-card:hover .img-wrap img { transform: scale(1.06); }
        .product-card .badge { position: absolute; top: 12px; left: 12px; background: var(--primary); color: #fff; padding: 5px 12px; border-radius: 8px; font-size: 11px; font-weight: 700; }
        .product-card .badge.sale { background: var(--accent); }
        .product-card .wish-btn { position: absolute; top: 12px; right: 12px; width: 34px; height: 34px; border-radius: 50%; background: #fff; display: grid; place-items: center; font-size: 14px; color: var(--muted); box-shadow: 0 2px 8px rgba(0,0,0,0.08); transition: var(--transition); }
        .product-card .wish-btn:hover { color: var(--accent); transform: scale(1.1); }
        .product-card .body { padding: 16px 16px 12px; flex: 1; display: flex; flex-direction: column; gap: 6px; }
        .product-card .body .category-tag { font-size: 11px; color: var(--accent-hover); text-transform: uppercase; letter-spacing: 0.4px; font-weight: 700; }
        .product-card .body h5 { font-size: 15px; font-weight: 600; line-height: 1.4; }
        .product-card .body .rating { display: flex; align-items: center; gap: 4px; font-size: 13px; color: var(--warning); }
        .product-card .body .rating span { color: var(--muted); font-weight: 500; font-size: 12px; }
        .product-card .body .price-row { display: flex; align-items: center; gap: 8px; margin-top: auto; padding-top: 4px; }
        .product-card .body .price { font-weight: 800; font-size: 18px; color: var(--primary); }
        .product-card .body .old-price { color: var(--muted-light); text-decoration: line-through; font-size: 13px; }
        .product-card .footer { padding: 0 16px 16px; }
        .product-card .footer .add-btn { width: 100%; padding: 10px; border-radius: var(--radius-sm); background: var(--bg); color: var(--primary); font-weight: 600; font-size: 13px; transition: var(--transition); display: flex; align-items: center; justify-content: center; gap: 6px; border: 1px solid var(--surface); }
        .product-card .footer .add-btn:hover { background: var(--primary); color: #fff; border-color: var(--primary); }
        .product-card .footer .add-btn.added { background: var(--accent); color: #fff; border-color: var(--accent); }

        /* ========== DEAL ========== */
        .deal-wrap { display: flex; gap: 0; background: var(--bg-card); border-radius: var(--radius); overflow: hidden; box-shadow: var(--shadow); border: 1px solid var(--surface); }
        .deal-wrap .deal-img { flex: 0 0 50%; background: var(--bg); }
        .deal-wrap .deal-img img { width: 100%; height: 100%; object-fit: cover; }
        .deal-wrap .deal-content { flex: 1; padding: 40px; display: flex; flex-direction: column; justify-content: center; }
        .deal-wrap .deal-content .tag { display: inline-flex; align-items: center; gap: 6px; background: rgba(245,158,11,0.12); color: #b45309; padding: 5px 12px; border-radius: 8px; font-size: 12px; font-weight: 700; align-self: flex-start; margin-bottom: 14px; }
        .deal-wrap .deal-content h3 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 28px; font-weight: 800; margin-bottom: 8px; }
        .deal-wrap .deal-content .desc { color: var(--muted); margin-bottom: 20px; font-size: 15px; }
        .deal-wrap .deal-content .price-big { font-size: 32px; font-weight: 800; color: var(--primary); }
        .deal-wrap .deal-content .price-big .old { font-size: 18px; font-weight: 500; color: var(--muted-light); text-decoration: line-through; margin-left: 10px; }
        .deal-wrap .deal-content .stock { font-size: 14px; color: var(--muted); margin: 6px 0 20px; }
        .deal-wrap .deal-content .stock strong { color: var(--accent-hover); }
        .timer-grid { display: flex; gap: 12px; margin-bottom: 24px; }
        .timer-box { background: var(--bg); padding: 10px 16px; border-radius: var(--radius-sm); min-width: 72px; text-align: center; border: 1px solid var(--surface); }
        .timer-box .num { font-size: 24px; font-weight: 800; color: var(--primary); line-height: 1.2; }
        .timer-box .label { font-size: 11px; color: var(--muted); font-weight: 600; }

        /* ========== TESTIMONIALS ========== */
        .testimonials-scroll { display: flex; gap: 20px; overflow-x: auto; padding-bottom: 20px; scroll-snap-type: x mandatory; }
        .testimonials-scroll::-webkit-scrollbar { height: 6px; }
        .testimonials-scroll::-webkit-scrollbar-thumb { background: var(--surface); border-radius: 999px; }
        .testimonial-card { flex: 0 0 340px; background: var(--bg-card); border-radius: var(--radius); padding: 28px; box-shadow: var(--shadow-sm); scroll-snap-align: start; border: 1px solid var(--surface); }
        .testimonial-card .stars { color: var(--warning); font-size: 16px; margin-bottom: 12px; }
        .testimonial-card blockquote { font-size: 15px; line-height: 1.6; color: var(--primary); margin-bottom: 20px; font-weight: 500; }
        .testimonial-card .author { display: flex; align-items: center; gap: 12px; }
        .testimonial-card .author .avatar { width: 44px; height: 44px; border-radius: 50%; object-fit: cover; }
        .testimonial-card .author .name { font-weight: 700; font-size: 14px; }
        .testimonial-card .author .role { font-size: 12px; color: var(--muted); }

        /* ========== NEWSLETTER ========== */
        .newsletter-wrap { background: var(--primary); border-radius: var(--radius); padding: 48px; color: #fff; display: flex; align-items: center; justify-content: space-between; gap: 32px; flex-wrap: wrap; position: relative; overflow: hidden; }
        .newsletter-wrap::before { content: ''; position: absolute; top: -40%; right: -5%; width: 360px; height: 360px; background: var(--accent); filter: blur(140px); opacity: 0.18; border-radius: 50%; pointer-events: none; }
        .newsletter-wrap .text { position: relative; z-index: 1; }
        .newsletter-wrap .text h3 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 28px; font-weight: 800; margin-bottom: 6px; }
        .newsletter-wrap .text p { color: var(--muted-light); font-size: 15px; }
        .newsletter-wrap form { display: flex; gap: 10px; flex: 1; max-width: 460px; position: relative; z-index: 1; }
        .newsletter-wrap form input { flex: 1; padding: 14px 20px; border-radius: var(--radius-sm); border: 1px solid rgba(255,255,255,0.2); font-size: 14px; background: rgba(255,255,255,0.06); color: #fff; transition: var(--transition); }
        .newsletter-wrap form input::placeholder { color: var(--muted-light); }
        .newsletter-wrap form input:focus { outline: none; border-color: var(--accent); background: rgba(255,255,255,0.12); }
        .newsletter-wrap form .btn { padding: 14px 28px; }
        #newsletterMsg { position: absolute; bottom: -28px; left: 0; font-size: 13px; font-weight: 500; color: var(--accent); }

        /* ========== FOOTER ========== */
        footer { padding: 56px 0 28px; background: var(--bg-card); border-top: 1px solid var(--surface); margin-top: 56px; }
        .footer-grid { display: grid; grid-template-columns: 2fr 1fr 1fr 1fr; gap: 40px; margin-bottom: 40px; }
        .footer-grid .brand-col .brand { color: var(--primary); font-size: 22px; margin-bottom: 12px; }
        .footer-grid .brand-col p { color: var(--muted); font-size: 14px; max-width: 280px; line-height: 1.6; }
        .footer-grid .brand-col .socials { display: flex; gap: 10px; margin-top: 20px; }
        .footer-grid .brand-col .socials a { width: 38px; height: 38px; border-radius: var(--radius-sm); background: var(--bg); display: grid; place-items: center; color: var(--muted); transition: var(--transition); }
        .footer-grid .brand-col .socials a:hover { background: var(--accent); color: #fff; }
        .footer-grid .col h5 { font-weight: 700; font-size: 15px; margin-bottom: 16px; color: var(--primary); }
        .footer-grid .col ul { list-style: none; display: flex; flex-direction: column; gap: 10px; }
        .footer-grid .col ul li a { color: var(--muted); font-size: 14px; transition: var(--transition); }
        .footer-grid .col ul li a:hover { color: var(--accent-hover); }
        .footer-bottom { text-align: center; padding-top: 28px; border-top: 1px solid var(--surface); color: var(--muted); font-size: 13px; }

        /* ========== TOAST ========== */
        .toast {
            position: fixed; bottom: 24px; right: 24px; background: var(--primary);
            color: #fff; padding: 12px 20px; border-radius: var(--radius-sm);
            box-shadow: 0 10px 30px rgba(0,0,0,0.2); font-size: 14px; font-weight: 500;
            display: flex; align-items: center; gap: 10px; z-index: 999;
            transform: translateY(120%); opacity: 0; transition: var(--transition);
        }
        .toast.show { transform: translateY(0); opacity: 1; }
        .toast i { color: var(--accent); }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 1200px) {
            .products-grid { grid-template-columns: repeat(3, 1fr); }
            .categories-grid { grid-template-columns: repeat(3, 1fr); }
            .footer-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 992px) {
            .hero h1 { font-size: 38px; }
            .hero { min-height: 400px; margin: 16px 16px 0; }
            .hero .container { padding: 32px; }
            .deal-wrap { flex-direction: column; }
            .deal-wrap .deal-img { flex: 0 0 280px; }
            .deal-wrap .deal-content { padding: 28px; }
            .newsletter-wrap { padding: 36px; flex-direction: column; text-align: center; }
            .newsletter-wrap form { max-width: 100%; width: 100%; justify-content: center; }
            #newsletterMsg { position: static; margin-top: 10px; }
        }
        @media (max-width: 768px) {
            nav.main-nav { display: none; }
            .mobile-toggle { display: grid; place-items: center; }
            .search-wrap { display: none; }
            .products-grid { grid-template-columns: repeat(2, 1fr); gap: 14px; }
            .categories-grid { grid-template-columns: repeat(2, 1fr); }
            .hero h1 { font-size: 30px; }
            .footer-grid { grid-template-columns: 1fr; gap: 28px; }
            .newsletter-wrap form { flex-direction: column; }
            .newsletter-wrap form .btn { width: 100%; }
            .deal-wrap .deal-content h3 { font-size: 22px; }
            .deal-wrap .deal-content .price-big { font-size: 26px; }
        }
        @media (max-width: 480px) {
            .products-grid { grid-template-columns: 1fr; }
            .categories-grid { grid-template-columns: repeat(2, 1fr); gap: 10px; }
            .hero { margin: 0; border-radius: 0; padding: 40px 0; }
            .hero h1 { font-size: 26px; }
            .container { padding: 0 16px; }
            .timer-box { min-width: 56px; padding: 8px 10px; }
            .timer-box .num { font-size: 18px; }
            .section-header .title-group h2 { font-size: 22px; }
        }
    </style>
</head>

<body>

    <!-- ===== HEADER ===== -->
    <header>
        <div class="container header-inner">
            <div style="display:flex;align-items:center;gap:10px;">
                <button class="mobile-toggle" id="mobileToggle" aria-label="Toggle menu">
                    <i class="fas fa-bars"></i>
                </button>
                <a class="brand" href="#">
                    <i class="fas fa-cube"></i>
                    <span>Nexus<span class="accent">Shop</span></span>
                </a>
            </div>

            <nav class="main-nav" aria-label="Main navigation">
                <ul>
                    <li><a href="#" class="active"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="#categories"><i class="fas fa-th-large"></i> Categories</a></li>
                    <li><a href="#products"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
                    <li><a href="#testimonials"><i class="fas fa-star"></i> Reviews</a></li>
                </ul>
            </nav>

            <div style="display:flex;align-items:center;gap:10px;">
                <div class="search-wrap" role="search">
                    <input type="search" id="searchInput" placeholder="Search products..." aria-label="Search" />
                    <button id="searchBtn" aria-label="Submit search"><i class="fas fa-search"></i></button>
                </div>

                <div class="header-actions">
                    <button class="icon-btn" title="Account" aria-label="Account"><i class="far fa-user"></i></button>
                    <button class="icon-btn" title="Wishlist" aria-label="Wishlist"><i class="far fa-heart"></i></button>
                    <div style="position:relative;">
                        <button class="icon-btn" id="cartBtn" title="Cart" aria-label="Cart">
                            <i class="fas fa-shopping-bag"></i>
                        </button>
                        <span class="cart-count" id="cartCount">0</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Mobile Menu -->
        <div id="mobileMenu">
            <div class="container">
                <ul>
                    <li><a href="#"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="#categories"><i class="fas fa-th-large"></i> Categories</a></li>
                    <li><a href="#products"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
                    <li><a href="#testimonials"><i class="fas fa-star"></i> Reviews</a></li>
                    <li><a href="#"><i class="far fa-user"></i> Account</a></li>
                </ul>
            </div>
        </div>
    </header>

    <!-- ===== MAIN ===== -->
    <main>

        <!-- HERO -->
        <section class="hero" aria-label="Hero banner">
            <div class="container">
                <div class="badge"><i class="fas fa-bolt"></i> Premium Tech & Lifestyle</div>
                <h1>Elevate Your <br>Everyday.</h1>
                <p>Discover a curated selection of next-generation gadgets, premium apparel, and essential accessories.</p>
                <div class="actions">
                    <button class="btn btn-primary" id="shopNow">Shop Collection <i class="fas fa-arrow-right"></i></button>
                    <button class="btn btn-ghost" id="exploreDeals"><i class="fas fa-tag"></i> View Deals</button>
                </div>
            </div>
        </section>

        <!-- CATEGORIES -->
        <section class="section" id="categories" aria-labelledby="cat-title">
            <div class="container">
                <div class="section-header">
                    <div class="title-group">
                        <h2 id="cat-title">Shop by Category</h2>
                        <p>Find exactly what you need</p>
                    </div>
                    <a href="#" class="view-all">All Categories <i class="fas fa-arrow-right"></i></a>
                </div>
                <div class="categories-grid" id="categoriesGrid" aria-live="polite"></div>
            </div>
        </section>

        <!-- PRODUCTS -->
        <section class="section" id="products" aria-labelledby="prod-title">
            <div class="container">
                <div class="section-header">
                    <div class="title-group">
                        <h2 id="prod-title">Trending Now</h2>
                        <p>Our most popular products right now</p>
                    </div>
                    <a href="#" class="view-all">View All <i class="fas fa-arrow-right"></i></a>
                </div>
                <div class="products-grid" id="productsGrid" aria-live="polite"></div>
            </div>
        </section>

        <!-- DEAL -->
        <section class="section" id="deals" aria-labelledby="deals-title">
            <div class="container">
                <div class="section-header">
                    <div class="title-group">
                        <h2 id="deals-title">Deal of the Day</h2>
                        <p>Exclusive offers for a limited time</p>
                    </div>
                </div>
                <div class="deal-wrap">
                    <div class="deal-img">
                        <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=800&q=80" alt="MacBook Air M2" loading="lazy">
                    </div>
                    <div class="deal-content">
                        <span class="tag"><i class="fas fa-bolt"></i> Flash Sale</span>
                        <h3>MacBook Air M2</h3>
                        <p class="desc">Thin, light, and incredibly powerful — the M2 chip redefines performance.</p>
                        <div>
                            <span class="price-big">$999 <span class="old">$1,199</span></span>
                        </div>
                        <p class="stock">Only <strong>12</strong> items left — hurry!</p>
                        <div class="timer-grid" id="dealTimer">
                            <div class="timer-box"><div class="num" id="dealDays">0</div><div class="label">Days</div></div>
                            <div class="timer-box"><div class="num" id="dealHours">00</div><div class="label">Hours</div></div>
                            <div class="timer-box"><div class="num" id="dealMinutes">00</div><div class="label">Mins</div></div>
                            <div class="timer-box"><div class="num" id="dealSeconds">00</div><div class="label">Secs</div></div>
                        </div>
                        <button class="btn btn-primary" id="buyDeal"><i class="fas fa-cart-plus"></i> Add to Cart</button>
                    </div>
                </div>
            </div>
        </section>

        <!-- TESTIMONIALS -->
        <section class="section" id="testimonials" aria-labelledby="test-title">
            <div class="container">
                <div class="section-header">
                    <div class="title-group">
                        <h2 id="test-title">Customer Reviews</h2>
                        <p>Real feedback from our community</p>
                    </div>
                </div>
                <div class="testimonials-scroll" id="testimonialsList"></div>
            </div>
        </section>

        <!-- NEWSLETTER -->
        <section class="section" aria-labelledby="news-title">
            <div class="container">
                <div class="newsletter-wrap">
                    <div class="text">
                        <h3 id="news-title">Stay in the Loop</h3>
                        <p>Get early access to drops, deals, and product updates.</p>
                    </div>
                    <form id="newsletterForm">
                        <input type="email" id="newsletterEmail" placeholder="Enter your email" required aria-label="Email address" />
                        <button type="submit" class="btn btn-primary">Subscribe</button>
                        <span id="newsletterMsg" role="status"></span>
                    </form>
                </div>
            </div>
        </section>

    </main>

    <!-- ===== FOOTER ===== -->
    <footer>
        <div class="container">
            <div class="footer-grid">
                <div class="brand-col">
                    <a class="brand" href="#">
                        <i class="fas fa-cube"></i>
                        <span>Nexus<span class="accent">Shop</span></span>
                    </a>
                    <p>Curated tech, apparel, and everyday essentials designed to elevate your routine.</p>
                    <div class="socials">
                        <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                        <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                        <a href="#" aria-label="GitHub"><i class="fab fa-github"></i></a>
                    </div>
                </div>
                <div class="col">
                    <h5>Shop</h5>
                    <ul>
                        <li><a href="#products">All Products</a></li>
                        <li><a href="#deals">Deals</a></li>
                        <li><a href="#categories">Categories</a></li>
                    </ul>
                </div>
                <div class="col">
                    <h5>Support</h5>
                    <ul>
                        <li><a href="#">Help Center</a></li>
                        <li><a href="#">Shipping</a></li>
                        <li><a href="#">Returns</a></li>
                    </ul>
                </div>
                <div class="col">
                    <h5>Company</h5>
                    <ul>
                        <li><a href="#">About Us</a></li>
                        <li><a href="#">Careers</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                &copy; <span id="year"></span> NexusShop. All rights reserved.
            </div>
        </div>
    </footer>

    <!-- Toast -->
    <div class="toast" id="toast"><i class="fas fa-check-circle"></i><span id="toastMsg">Added to cart</span></div>

    <script>
        /* ========== DATA ========== */
        const categories = [
            { name: 'Electronics', count: 124, icon: 'fa-laptop' },
            { name: 'Apparel', count: 86, icon: 'fa-shirt' },
            { name: 'Accessories', count: 210, icon: 'fa-watch' },
            { name: 'Home', count: 64, icon: 'fa-couch' },
            { name: 'Gaming', count: 42, icon: 'fa-gamepad' },
            { name: 'Audio', count: 58, icon: 'fa-headphones' }
        ];

        const products = [
            { id: 1, name: 'AeroPods Pro', category: 'Audio', price: 199, oldPrice: 249, rating: 4.8, reviews: 132, badge: 'Sale', img: 'https://images.unsplash.com/photo-1600294037681-c80b4cb5b434?auto=format&fit=crop&w=600&q=80' },
            { id: 2, name: 'Nova Mechanical Keyboard', category: 'Electronics', price: 129, oldPrice: null, rating: 4.9, reviews: 98, badge: 'New', img: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?auto=format&fit=crop&w=600&q=80' },
            { id: 3, name: 'Everyday Hoodie', category: 'Apparel', price: 59, oldPrice: 79, rating: 4.6, reviews: 74, badge: 'Sale', img: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=600&q=80' },
            { id: 4, name: 'Smart Watch S2', category: 'Accessories', price: 249, oldPrice: null, rating: 4.7, reviews: 156, badge: '', img: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=600&q=80' },
            { id: 5, name: 'Minimal Desk Lamp', category: 'Home', price: 39, oldPrice: 49, rating: 4.5, reviews: 41, badge: 'Sale', img: 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=600&q=80' },
            { id: 6, name: 'Pro Wireless Mouse', category: 'Gaming', price: 89, oldPrice: null, rating: 4.8, reviews: 112, badge: 'New', img: 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?auto=format&fit=crop&w=600&q=80' },
            { id: 7, name: '4K Action Cam', category: 'Electronics', price: 299, oldPrice: 349, rating: 4.7, reviews: 63, badge: 'Sale', img: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80' },
            { id: 8, name: 'Canvas Backpack', category: 'Accessories', price: 69, oldPrice: null, rating: 4.6, reviews: 88, badge: '', img: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80' }
        ];

        const testimonials = [
            { quote: 'The quality exceeded my expectations. Fast shipping and great packaging.', name: 'Aarav Sharma', role: 'Verified Buyer', avatar: 'https://i.pravatar.cc/100?img=12' },
            { quote: 'NexusShop makes checkout effortless and the support team is super responsive.', name: 'Priya Nair', role: 'Verified Buyer', avatar: 'https://i.pravatar.cc/100?img=32' },
            { quote: 'I keep coming back for the deals. Everything feels curated and trustworthy.', name: 'Daniel Kim', role: 'Verified Buyer', avatar: 'https://i.pravatar.cc/100?img=45' }
        ];

        /* ========== STATE ========== */
        let cartCount = 0;

        /* ========== RENDER ========== */
        function renderCategories() {
            const grid = document.getElementById('categoriesGrid');
            grid.innerHTML = categories.map(c => `
                <div class="cat-card" tabindex="0">
                    <div class="icon-wrap"><i class="fas ${c.icon}"></i></div>
                    <h4>${c.name}</h4>
                    <div class="count">${c.count} items</div>
                </div>
            `).join('');
        }

        function renderProducts(list = products) {
            const grid = document.getElementById('productsGrid');
            if (!list.length) {
                grid.innerHTML = `<p style="grid-column:1/-1;text-align:center;color:var(--muted);padding:40px 0;">No products found.</p>`;
                return;
            }
            grid.innerHTML = list.map(p => `
                <article class="product-card">
                    <div class="img-wrap">
                        <img src="${p.img}" alt="${p.name}" loading="lazy">
                        ${p.badge ? `<span class="badge ${p.badge === 'Sale' ? 'sale' : ''}">${p.badge}</span>` : ''}
                        <button class="wish-btn" aria-label="Add ${p.name} to wishlist"><i class="far fa-heart"></i></button>
                    </div>
                    <div class="body">
                        <span class="category-tag">${p.category}</span>
                        <h5>${p.name}</h5>
                        <div class="rating">
                            <i class="fas fa-star"></i>
                            <span>${p.rating} (${p.reviews})</span>
                        </div>
                        <div class="price-row">
                            <span class="price">$${p.price}</span>
                            ${p.oldPrice ? `<span class="old-price">$${p.oldPrice}</span>` : ''}
                        </div>
                    </div>
                    <div class="footer">
                        <button class="add-btn" data-id="${p.id}">
                            <i class="fas fa-cart-plus"></i> Add to Cart
                        </button>
                    </div>
                </article>
            `).join('');

            // Add-to-cart handlers
            grid.querySelectorAll('.add-btn').forEach(btn => {
                btn.addEventListener('click', () => {
                    addToCart(btn);
                });
            });
        }

        function renderTestimonials() {
            const list = document.getElementById('testimonialsList');
            list.innerHTML = testimonials.map(t => `
                <div class="testimonial-card">
                    <div class="stars">★★★★★</div>
                    <blockquote>“${t.quote}”</blockquote>
                    <div class="author">
                        <img class="avatar" src="${t.avatar}" alt="${t.name}">
                        <div>
                            <div class="name">${t.name}</div>
                            <div class="role">${t.role}</div>
                        </div>
                    </div>
                </div>
            `).join('');
        }

        /* ========== CART ========== */
        function addToCart(btn) {
            cartCount++;
            document.getElementById('cartCount').textContent = cartCount;
            if (btn) {
                btn.classList.add('added');
                btn.innerHTML = '<i class="fas fa-check"></i> Added';
                setTimeout(() => {
                    btn.classList.remove('added');
                    btn.innerHTML = '<i class="fas fa-cart-plus"></i> Add to Cart';
                }, 1200);
            }
            showToast('Added to cart');
        }

        function showToast(msg) {
            const toast = document.getElementById('toast');
            document.getElementById('toastMsg').textContent = msg;
            toast.classList.add('show');
            clearTimeout(window._toastTimer);
            window._toastTimer = setTimeout(() => toast.classList.remove('show'), 2000);
        }

        /* ========== SEARCH ========== */
        function filterProducts() {
            const q = document.getElementById('searchInput').value.trim().toLowerCase();
            const filtered = products.filter(p =>
                p.name.toLowerCase().includes(q) ||
                p.category.toLowerCase().includes(q)
            );
            renderProducts(filtered);
        }

        /* ========== DEAL TIMER ========== */
        function startDealTimer() {
            // 24h rolling timer for demo
            const end = Date.now() + 24 * 60 * 60 * 1000;
            function tick() {
                const diff = Math.max(0, end - Date.now());
                const d = Math.floor(diff / 86400000);
                const h = Math.floor((diff % 86400000) / 3600000);
                const m = Math.floor((diff % 3600000) / 60000);
                const s = Math.floor((diff % 60000) / 1000);

                document.getElementById('dealDays').textContent = d;
                document.getElementById('dealHours').textContent = String(h).padStart(2, '0');
                document.getElementById('dealMinutes').textContent = String(m).padStart(2, '0');
                document.getElementById('dealSeconds').textContent = String(s).padStart(2, '0');
            }
            tick();
            setInterval(tick, 1000);
        }

        /* ========== INIT ========== */
        document.addEventListener('DOMContentLoaded', () => {
            document.getElementById('year').textContent = new Date().getFullYear();
            renderCategories();
            renderProducts();
            renderTestimonials();
            startDealTimer();

            // Mobile menu
            const toggle = document.getElementById('mobileToggle');
            const menu = document.getElementById('mobileMenu');
            toggle.addEventListener('click', () => menu.classList.toggle('open'));

            // Search
            document.getElementById('searchBtn').addEventListener('click', filterProducts);
            document.getElementById('searchInput').addEventListener('keyup', (e) => {
                if (e.key === 'Enter') filterProducts();
            });

            // Hero CTA
            document.getElementById('shopNow').addEventListener('click', () => {
                document.getElementById('products').scrollIntoView({ behavior: 'smooth' });
            });
            document.getElementById('exploreDeals').addEventListener('click', () => {
                document.getElementById('deals').scrollIntoView({ behavior: 'smooth' });
            });

            // Deal add
            document.getElementById('buyDeal').addEventListener('click', () => addToCart());

            // Newsletter
            document.getElementById('newsletterForm').addEventListener('submit', (e) => {
                e.preventDefault();
                const email = document.getElementById('newsletterEmail').value.trim();
                const msg = document.getElementById('newsletterMsg');
                if (!email) return;
                msg.textContent = 'Thanks! You are subscribed.';
                document.getElementById('newsletterEmail').value = '';
                setTimeout(() => { msg.textContent = ''; }, 3000);
            });
        });
    </script>
</body>
</html>
