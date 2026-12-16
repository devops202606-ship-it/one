<!-- ============================================================ -->
<!-- NexusShop - E-Commerce Web Application                       -->
<!-- UI Version: 4.0.1 (Aurora Commerce)                          -->
<!-- ============================================================ -->
<!doctype html>
<html lang="en" data-theme="light">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="app-version" content="4.0.1" />
    <title>NexusShop v4.0.1 — Next-Gen E-Commerce</title>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

    <style>
        :root {
            --bg: #f4f7fb;
            --bg-card: #ffffff;
            --primary: #0f172a;
            --primary-soft: #1e293b;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --text-light: #94a3b8;
            --accent: #10b981;
            --accent-hover: #059669;
            --accent-soft: #ecfdf5;
            --surface: #e2e8f0;
            --warning: #f59e0b;
            --danger: #ef4444;
            --radius: 16px;
            --radius-sm: 10px;
            --shadow-sm: 0 2px 8px rgba(15,23,42,0.05);
            --shadow: 0 10px 30px rgba(15,23,42,0.08);
            --shadow-hover: 0 18px 42px rgba(16,185,129,0.18);
            --transition: 0.28s cubic-bezier(0.4, 0, 0.2, 1);
            --container: 1240px;
        }
        [data-theme="dark"] {
            --bg: #0b1120;
            --bg-card: #111827;
            --text-main: #f1f5f9;
            --text-muted: #94a3b8;
            --text-light: #64748b;
            --surface: #1e293b;
            --accent-soft: rgba(16, 185, 129, 0.12);
        }
        * { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }
        body {
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            background: var(--bg);
            color: var(--text-main);
            line-height: 1.6;
            overflow-x: hidden;
        }
        a { color: inherit; text-decoration: none; }
        img { display: block; max-width: 100%; }
        button { cursor: pointer; font-family: inherit; border: none; background: none; color: inherit; }
        .container { width: 100%; max-width: var(--container); margin: 0 auto; padding: 0 20px; }

        /* VERSION BADGE */
        .version-badge {
            display: inline-flex; align-items: center; gap: 4px;
            background: rgba(16, 185, 129, 0.16);
            border: 1px solid rgba(16, 185, 129, 0.35);
            color: #34d399; font-size: 10px; font-weight: 700;
            padding: 2px 7px; border-radius: 999px;
            vertical-align: middle; margin-left: 6px;
        }

        /* PROMO BAR */
        .promo-bar {
            background: linear-gradient(90deg, #0f172a, #1e293b, #0f172a);
            color: #e2e8f0; font-size: 12px; padding: 7px 0;
            overflow: hidden; white-space: nowrap;
        }
        .promo-track { display: inline-flex; gap: 40px; animation: marquee 22s linear infinite; }
        .promo-track span { display: inline-flex; align-items: center; gap: 6px; }
        .promo-track i { color: var(--accent); }
        @keyframes marquee { 0% { transform: translateX(0); } 100% { transform: translateX(-50%); } }

        /* BUTTONS */
        .btn {
            display: inline-flex; align-items: center; justify-content: center; gap: 8px;
            padding: 12px 24px; border-radius: var(--radius-sm);
            font-weight: 600; font-size: 14px; transition: var(--transition);
            border: 2px solid transparent; white-space: nowrap;
        }
        .btn-primary { background: var(--accent); color: #fff; border-color: var(--accent); }
        .btn-primary:hover { background: var(--accent-hover); transform: translateY(-2px); }
        .btn-ghost { background: rgba(255,255,255,0.12); color: #fff; border-color: rgba(255,255,255,0.24); }
        .btn-ghost:hover { background: rgba(255,255,255,0.22); }

        /* HEADER */
        header {
            position: sticky; top: 0; z-index: 90;
            background: rgba(15, 23, 42, 0.95); backdrop-filter: blur(14px);
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }
        .header-inner { display: flex; align-items: center; justify-content: space-between; gap: 12px; padding: 12px 0; }
        .brand { display: flex; align-items: center; gap: 10px; font-family: 'Plus Jakarta Sans', sans-serif; font-weight: 800; font-size: 21px; color: #fff; }
        .brand .accent { color: var(--accent); }
        .brand-icon {
            width: 34px; height: 34px; border-radius: 10px;
            background: linear-gradient(135deg, var(--accent), #34d399);
            display: grid; place-items: center; color: #0f172a; font-size: 17px;
        }
        nav.main-nav ul { display: flex; gap: 4px; list-style: none; align-items: center; }
        nav.main-nav li a { display: flex; align-items: center; gap: 6px; padding: 8px 12px; border-radius: 8px; font-size: 13.5px; font-weight: 500; color: #94a3b8; }
        nav.main-nav li a:hover, nav.main-nav li a.active { background: rgba(255,255,255,0.1); color: #fff; }
        .header-actions { display: flex; align-items: center; gap: 4px; }
        .icon-btn { width: 38px; height: 38px; display: grid; place-items: center; border-radius: 50%; font-size: 16px; color: #cbd5e1; position: relative; }
        .icon-btn:hover { background: rgba(255,255,255,0.12); color: #fff; }
        .badge-dot { position: absolute; top: 2px; right: 2px; background: var(--accent); color: #0f172a; font-size: 10px; font-weight: 800; min-width: 17px; height: 17px; padding: 0 4px; border-radius: 999px; display: grid; place-items: center; border: 2px solid #0f172a; }
        .search-wrap { display: flex; align-items: center; background: rgba(255,255,255,0.1); border-radius: 8px; padding: 0 10px; }
        .search-wrap input { border: 0; background: transparent; outline: none; width: 170px; padding: 8px 0; font-size: 13px; color: #fff; }
        .search-wrap input::placeholder { color: #94a3b8; }
        .search-wrap button { color: #94a3b8; padding-left: 6px; }
        .mobile-toggle { display: none; width: 38px; height: 38px; border-radius: 8px; background: rgba(255,255,255,0.1); color: #fff; }
        #mobileMenu { display: none; background: #1e293b; padding: 10px 0 16px; }
        #mobileMenu.open { display: block; }
        #mobileMenu ul { list-style: none; display: flex; flex-direction: column; gap: 4px; }
        #mobileMenu ul li a { display: flex; align-items: center; gap: 10px; padding: 10px 14px; border-radius: 8px; color: #cbd5e1; }
        #mobileMenu ul li a i { width: 18px; color: var(--accent); }

        /* HERO */
        .hero { position: relative; display: flex; align-items: center; min-height: 480px; border-radius: 22px; overflow: hidden; margin: 22px auto 0; max-width: var(--container); background: #0f172a; }
        .hero::before { content: ''; position: absolute; inset: 0; background: url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1500&q=80') center/cover no-repeat; opacity: 0.42; }
        .hero::after { content: ''; position: absolute; inset: 0; background: linear-gradient(100deg, #0f172a 15%, rgba(15,23,42,0.75) 55%, rgba(16,185,129,0.25) 100%); }
        .hero .container { position: relative; z-index: 1; padding: 42px 48px; display: flex; justify-content: space-between; align-items: center; gap: 28px; flex-wrap: wrap; }
        .hero-copy { max-width: 560px; }
        .hero .badge { display: inline-flex; align-items: center; gap: 6px; background: rgba(16,185,129,0.18); color: #34d399; border: 1px solid rgba(16,185,129,0.35); padding: 5px 12px; border-radius: 999px; font-size: 12px; font-weight: 600; margin-bottom: 14px; }
        .hero h1 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 46px; font-weight: 800; color: #fff; line-height: 1.12; margin-bottom: 14px; }
        .hero h1 span { color: #34d399; }
        .hero p { color: #cbd5e1; font-size: 16px; margin-bottom: 24px; }
        .hero .actions { display: flex; gap: 10px; flex-wrap: wrap; }
        .hero-stats { display: flex; gap: 12px; flex-wrap: wrap; }
        .stat-card { background: rgba(255,255,255,0.08); backdrop-filter: blur(10px); border: 1px solid rgba(255,255,255,0.14); border-radius: 12px; padding: 14px 18px; color: #fff; min-width: 110px; text-align: center; }
        .stat-card strong { display: block; font-size: 20px; font-weight: 800; color: #34d399; }
        .stat-card span { font-size: 11.5px; color: #cbd5e1; }

        /* TRUST STRIP */
        .trust-strip { display: grid; grid-template-columns: repeat(4, 1fr); gap: 14px; margin-top: 22px; }
        .trust-item { background: var(--bg-card); border: 1px solid var(--surface); border-radius: var(--radius); padding: 16px 18px; display: flex; align-items: center; gap: 12px; }
        .trust-item i { width: 42px; height: 42px; border-radius: 10px; background: var(--accent-soft); color: var(--accent-hover); display: grid; place-items: center; font-size: 17px; }
        .trust-item h5 { font-size: 13.5px; font-weight: 700; }
        .trust-item p { font-size: 12px; color: var(--text-muted); }

        /* SECTIONS */
        .section { padding: 46px 0; }
        .section-header { display: flex; align-items: flex-end; justify-content: space-between; gap: 14px; margin-bottom: 24px; flex-wrap: wrap; }
        .section-header h2 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 26px; font-weight: 800; }
        .section-header p { color: var(--text-muted); font-size: 13.5px; }

        /* CATEGORIES */
        .categories-grid { display: grid; grid-template-columns: repeat(6, 1fr); gap: 14px; }
        .cat-card { background: var(--bg-card); border-radius: var(--radius); padding: 20px 12px; text-align: center; border: 2px solid var(--surface); cursor: pointer; transition: var(--transition); }
        .cat-card:hover, .cat-card.active { transform: translateY(-3px); border-color: var(--accent); background: var(--accent-soft); }
        .cat-card .icon-wrap { width: 48px; height: 48px; border-radius: 12px; background: var(--accent-soft); display: grid; place-items: center; margin: 0 auto 10px; font-size: 18px; color: var(--accent-hover); }
        .cat-card:hover .icon-wrap, .cat-card.active .icon-wrap { background: var(--accent); color: #fff; }
        .cat-card h4 { font-size: 13.5px; font-weight: 700; }
        .cat-card .count { font-size: 11.5px; color: var(--text-muted); }

        /* FILTER BAR */
        .filter-bar { display: flex; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap; margin-bottom: 18px; background: var(--bg-card); border: 1px solid var(--surface); border-radius: var(--radius); padding: 10px 16px; }
        .active-filter-pill { display: inline-flex; align-items: center; gap: 6px; background: var(--accent-soft); color: var(--accent-hover); padding: 5px 12px; border-radius: 999px; font-size: 12.5px; font-weight: 600; }
        .sort-select { background: var(--bg); color: var(--text-main); border: 1px solid var(--surface); border-radius: 8px; padding: 7px 10px; font-size: 13px; }

        /* PRODUCTS */
        .products-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 18px; }
        .product-card { background: var(--bg-card); border-radius: var(--radius); overflow: hidden; border: 1px solid var(--surface); display: flex; flex-direction: column; transition: var(--transition); }
        .product-card:hover { transform: translateY(-5px); box-shadow: var(--shadow-hover); border-color: var(--accent); }
        .product-card .img-wrap { position: relative; aspect-ratio: 1/1; overflow: hidden; background: var(--bg); cursor: pointer; }
        .product-card .img-wrap img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.45s ease; }
        .product-card:hover .img-wrap img { transform: scale(1.06); }
        .product-card .badge { position: absolute; top: 10px; left: 10px; background: var(--primary); color: #fff; padding: 4px 10px; border-radius: 6px; font-size: 10.5px; font-weight: 800; }
        .product-card .badge.sale { background: var(--accent); }
        .product-card .wish-btn { position: absolute; top: 10px; right: 10px; width: 34px; height: 34px; border-radius: 50%; background: rgba(255,255,255,0.92); display: grid; place-items: center; font-size: 13px; color: #64748b; }
        .product-card .wish-btn.active { color: #ef4444; background: #fee2e2; }
        .product-card .body { padding: 14px 14px 10px; flex: 1; display: flex; flex-direction: column; gap: 5px; }
        .product-card .category-tag { font-size: 10.5px; color: var(--accent-hover); text-transform: uppercase; font-weight: 700; }
        .product-card h5 { font-size: 14.5px; font-weight: 700; cursor: pointer; }
        .product-card .rating { font-size: 12.5px; color: var(--warning); }
        .product-card .rating span { color: var(--text-muted); font-size: 11.5px; }
        .product-card .price-row { display: flex; align-items: center; gap: 8px; margin-top: auto; padding-top: 4px; }
        .product-card .price { font-weight: 800; font-size: 18px; }
        .product-card .old-price { color: var(--text-light); text-decoration: line-through; font-size: 12.5px; }
        .product-card .footer { padding: 0 14px 14px; }
        .product-card .add-btn { width: 100%; padding: 10px; border-radius: 8px; background: var(--bg); color: var(--text-main); font-weight: 700; font-size: 13px; border: 1px solid var(--surface); display: flex; align-items: center; justify-content: center; gap: 6px; }
        .product-card .add-btn:hover { background: #0f172a; color: #fff; }
        .product-card .add-btn.added { background: var(--accent); color: #fff; border-color: var(--accent); }

        /* DEAL */
        .deal-wrap { display: flex; background: var(--bg-card); border-radius: 18px; overflow: hidden; border: 1px solid var(--surface); }
        .deal-img { flex: 0 0 48%; }
        .deal-img img { width: 100%; height: 100%; object-fit: cover; }
        .deal-content { flex: 1; padding: 36px; display: flex; flex-direction: column; justify-content: center; }
        .deal-content .tag { display: inline-flex; align-items: center; gap: 5px; background: rgba(245,158,11,0.15); color: #d97706; padding: 4px 10px; border-radius: 6px; font-size: 11.5px; font-weight: 700; align-self: flex-start; margin-bottom: 12px; }
        .deal-content h3 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 28px; font-weight: 800; margin-bottom: 6px; }
        .deal-content .desc { color: var(--text-muted); margin-bottom: 16px; font-size: 14.5px; }
        .deal-content .price-big { font-size: 32px; font-weight: 800; }
        .deal-content .price-big .old { font-size: 18px; color: var(--text-light); text-decoration: line-through; margin-left: 8px; font-weight: 500; }
        .stock-bar { height: 7px; background: var(--surface); border-radius: 999px; overflow: hidden; margin: 14px 0 18px; }
        .stock-bar-fill { height: 100%; width: 75%; background: linear-gradient(90deg, var(--accent), #34d399); }
        .timer-grid { display: flex; gap: 10px; margin-bottom: 20px; }
        .timer-box { background: var(--bg); padding: 8px 14px; border-radius: 8px; min-width: 66px; text-align: center; border: 1px solid var(--surface); }
        .timer-box .num { font-size: 22px; font-weight: 800; }
        .timer-box .label { font-size: 10.5px; color: var(--text-muted); font-weight: 600; }

        /* TESTIMONIALS */
        .testimonials-scroll { display: flex; gap: 18px; overflow-x: auto; padding-bottom: 16px; }
        .testimonial-card { flex: 0 0 320px; background: var(--bg-card); border-radius: var(--radius); padding: 24px; border: 1px solid var(--surface); }
        .testimonial-card .stars { color: var(--warning); margin-bottom: 10px; }
        .testimonial-card blockquote { font-size: 14px; margin-bottom: 16px; font-weight: 500; }
        .testimonial-card .author { display: flex; align-items: center; gap: 10px; }
        .testimonial-card .avatar { width: 40px; height: 40px; border-radius: 50%; }
        .testimonial-card .name { font-weight: 700; font-size: 13.5px; }
        .testimonial-card .role { font-size: 11.5px; color: var(--text-muted); }

        /* NEWSLETTER */
        .newsletter-wrap { background: linear-gradient(135deg, #0f172a, #1e293b 60%, #064e3b); border-radius: 18px; padding: 40px; color: #fff; display: flex; align-items: center; justify-content: space-between; gap: 28px; flex-wrap: wrap; }
        .newsletter-wrap h3 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 26px; font-weight: 800; }
        .newsletter-wrap p { color: #cbd5e1; font-size: 14.5px; }
        .newsletter-wrap form { display: flex; gap: 8px; flex: 1; max-width: 440px; }
        .newsletter-wrap input { flex: 1; padding: 12px 16px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.2); background: rgba(255,255,255,0.08); color: #fff; font-size: 14px; outline: none; }

        /* FOOTER */
        footer { padding: 48px 0 24px; background: var(--bg-card); border-top: 1px solid var(--surface); margin-top: 48px; }
        .footer-grid { display: grid; grid-template-columns: 2fr 1fr 1fr 1fr; gap: 32px; margin-bottom: 32px; }
        .footer-grid .brand-col p { color: var(--text-muted); font-size: 13.5px; max-width: 270px; margin-top: 10px; }
        .footer-grid .col h5 { font-size: 14.5px; font-weight: 700; margin-bottom: 12px; }
        .footer-grid .col ul { list-style: none; display: flex; flex-direction: column; gap: 8px; }
        .footer-grid .col ul li a { color: var(--text-muted); font-size: 13.5px; }
        .footer-bottom { text-align: center; padding-top: 22px; border-top: 1px solid var(--surface); color: var(--text-muted); font-size: 12.5px; }

        /* CART DRAWER & MODAL & TOAST */
        .drawer-overlay, .modal-overlay { position: fixed; inset: 0; background: rgba(15,23,42,0.6); z-index: 200; opacity: 0; pointer-events: none; transition: opacity 0.25s ease; }
        .drawer-overlay.open, .modal-overlay.open { opacity: 1; pointer-events: auto; }
        .cart-drawer { position: fixed; top: 0; right: 0; width: 380px; max-width: 92vw; height: 100vh; background: var(--bg-card); z-index: 210; transform: translateX(100%); transition: transform 0.3s ease; display: flex; flex-direction: column; }
        .cart-drawer.open { transform: translateX(0); }
        .drawer-header { display: flex; justify-content: space-between; align-items: center; padding: 18px 20px; border-bottom: 1px solid var(--surface); }
        .drawer-body { flex: 1; overflow-y: auto; padding: 18px; display: flex; flex-direction: column; gap: 12px; }
        .cart-item { display: flex; gap: 10px; background: var(--bg); padding: 10px; border-radius: 10px; border: 1px solid var(--surface); align-items: center; }
        .cart-item img { width: 52px; height: 52px; border-radius: 8px; object-fit: cover; }
        .cart-item-info { flex: 1; }
        .cart-item-info h6 { font-size: 13.5px; font-weight: 700; }
        .cart-item-info p { font-size: 12.5px; color: var(--accent-hover); font-weight: 700; }
        .qty-controls { display: flex; align-items: center; gap: 6px; margin-top: 4px; }
        .qty-btn { width: 22px; height: 22px; border-radius: 5px; background: var(--bg-card); border: 1px solid var(--surface); font-weight: 700; }
        .remove-btn { color: var(--danger); padding: 6px; }
        .drawer-footer { padding: 18px 20px; border-top: 1px solid var(--surface); }
        .subtotal-row { display: flex; justify-content: space-between; font-weight: 800; font-size: 17px; margin-bottom: 12px; }
        .empty-cart { text-align: center; color: var(--text-muted); padding: 40px 10px; font-size: 14px; }
        .modal-overlay { display: grid; place-items: center; padding: 16px; z-index: 250; }
        .modal-card { background: var(--bg-card); border-radius: 18px; max-width: 680px; width: 100%; overflow: hidden; display: grid; grid-template-columns: 1fr 1fr; position: relative; }
        .modal-card img { width: 100%; height: 100%; object-fit: cover; min-height: 260px; }
        .modal-info { padding: 24px; display: flex; flex-direction: column; gap: 8px; }
        .modal-close { position: absolute; top: 10px; right: 10px; width: 32px; height: 32px; border-radius: 50%; background: rgba(15,23,42,0.75); color: #fff; display: grid; place-items: center; }
        .toast { position: fixed; bottom: 20px; right: 20px; background: #0f172a; color: #fff; padding: 10px 18px; border-radius: 10px; font-size: 13.5px; display: flex; align-items: center; gap: 8px; z-index: 999; transform: translateY(120%); opacity: 0; transition: var(--transition); }
        .toast.show { transform: translateY(0); opacity: 1; }
        .toast i { color: var(--accent); }

        @media (max-width: 1100px) {
            .products-grid { grid-template-columns: repeat(3, 1fr); }
            .categories-grid { grid-template-columns: repeat(3, 1fr); }
            .trust-strip { grid-template-columns: repeat(2, 1fr); }
            .footer-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 768px) {
            nav.main-nav, .search-wrap { display: none; }
            .mobile-toggle { display: grid; place-items: center; }
            .products-grid { grid-template-columns: repeat(2, 1fr); gap: 12px; }
            .categories-grid { grid-template-columns: repeat(2, 1fr); }
            .hero h1 { font-size: 32px; }
            .hero .container { padding: 28px 20px; }
            .deal-wrap, .modal-card { flex-direction: column; grid-template-columns: 1fr; }
            .footer-grid { grid-template-columns: 1fr; }
            .newsletter-wrap form { flex-direction: column; width: 100%; }
        }
        @media (max-width: 480px) {
            .products-grid { grid-template-columns: 1fr; }
            .trust-strip { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

    <!-- PROMO BAR -->
    <div class="promo-bar">
        <div class="promo-track">
            <span><i class="fas fa-truck-fast"></i> Free express shipping over $75</span>
            <span><i class="fas fa-shield-halved"></i> 30-day hassle-free returns</span>
            <span><i class="fas fa-bolt"></i> Flash Sale: Up to 40% off MacBook Air M2</span>
            <span><i class="fas fa-headset"></i> 24/7 customer support</span>
            <span><i class="fas fa-truck-fast"></i> Free express shipping over $75</span>
            <span><i class="fas fa-shield-halved"></i> 30-day hassle-free returns</span>
            <span><i class="fas fa-bolt"></i> Flash Sale: Up to 40% off MacBook Air M2</span>
            <span><i class="fas fa-headset"></i> 24/7 customer support</span>
        </div>
    </div>

    <!-- HEADER -->
    <header>
        <div class="container header-inner">
            <div style="display:flex;align-items:center;gap:8px;">
                <button class="mobile-toggle" id="mobileToggle" aria-label="Menu"><i class="fas fa-bars"></i></button>
                <a class="brand" href="#">
                    <div class="brand-icon"><i class="fas fa-cube"></i></div>
                    <span>Nexus<span class="accent">Shop</span></span>
                    <span class="version-badge">v4.0.1</span>
                </a>
            </div>

            <nav class="main-nav">
                <ul>
                    <li><a href="#" class="active"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="#categories"><i class="fas fa-th-large"></i> Categories</a></li>
                    <li><a href="#products"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
                    <li><a href="#testimonials"><i class="fas fa-star"></i> Reviews</a></li>
                </ul>
            </nav>

            <div style="display:flex;align-items:center;gap:8px;">
                <div class="search-wrap">
                    <input type="search" id="searchInput" placeholder="Search products..." />
                    <button id="searchBtn"><i class="fas fa-search"></i></button>
                </div>
                <div class="header-actions">
                    <button class="icon-btn" id="themeToggle" title="Toggle Theme"><i class="fas fa-moon"></i></button>
                    <button class="icon-btn" title="Wishlist">
                        <i class="far fa-heart"></i>
                        <span class="badge-dot" id="wishCount">0</span>
                    </button>
                    <button class="icon-btn" id="cartBtn" title="Cart">
                        <i class="fas fa-shopping-bag"></i>
                        <span class="badge-dot" id="cartCount">0</span>
                    </button>
                </div>
            </div>
        </div>

        <div id="mobileMenu">
            <div class="container">
                <ul>
                    <li><a href="#"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="#categories"><i class="fas fa-th-large"></i> Categories</a></li>
                    <li><a href="#products"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
                    <li><a href="#testimonials"><i class="fas fa-star"></i> Reviews</a></li>
                </ul>
            </div>
        </div>
    </header>

    <main>
        <!-- HERO -->
        <section class="hero">
            <div class="container">
                <div class="hero-copy">
                    <div class="badge"><i class="fas fa-bolt"></i> Premium Tech & Lifestyle • v4.0.1</div>
                    <h1>Elevate Your <br><span>Everyday.</span></h1>
                    <p>Discover a curated selection of next-generation gadgets, premium apparel, and essential accessories.</p>
                    <div class="actions">
                        <button class="btn btn-primary" id="shopNow">Shop Collection <i class="fas fa-arrow-right"></i></button>
                        <button class="btn btn-ghost" id="exploreDeals"><i class="fas fa-tag"></i> View Deals</button>
                    </div>
                </div>
                <div class="hero-stats">
                    <div class="stat-card"><strong>50K+</strong><span>Happy Buyers</span></div>
                    <div class="stat-card"><strong>4.9★</strong><span>Avg Rating</span></div>
                    <div class="stat-card"><strong>24h</strong><span>Fast Dispatch</span></div>
                </div>
            </div>
        </section>

        <!-- TRUST STRIP -->
        <div class="container">
            <div class="trust-strip">
                <div class="trust-item"><i class="fas fa-truck-fast"></i><div><h5>Free Shipping</h5><p>On orders over $75</p></div></div>
                <div class="trust-item"><i class="fas fa-lock"></i><div><h5>Secure Checkout</h5><p>256-bit SSL encryption</p></div></div>
                <div class="trust-item"><i class="fas fa-rotate-left"></i><div><h5>Easy Returns</h5><p>30-day money back</p></div></div>
                <div class="trust-item"><i class="fas fa-headset"></i><div><h5>24/7 Support</h5><p>Always here to help</p></div></div>
            </div>
        </div>

        <!-- CATEGORIES -->
        <section class="section" id="categories">
            <div class="container">
                <div class="section-header">
                    <div>
                        <h2>Shop by Category</h2>
                        <p>Click a category to filter instantly</p>
                    </div>
                    <a href="#products" style="color:var(--accent-hover);font-weight:600;font-size:14px;">All Products <i class="fas fa-arrow-right"></i></a>
                </div>
                <div class="categories-grid" id="categoriesGrid"></div>
            </div>
        </section>

        <!-- PRODUCTS -->
        <section class="section" id="products">
            <div class="container">
                <div class="section-header">
                    <div>
                        <h2>Trending Now</h2>
                        <p>Our most popular products right now</p>
                    </div>
                </div>
                <div class="filter-bar">
                    <div id="activeFilterBox">
                        <span class="active-filter-pill"><i class="fas fa-filter"></i> All Categories</span>
                    </div>
                    <div style="display:flex;align-items:center;gap:8px;">
                        <label for="sortSelect" style="font-size:13px;color:var(--text-muted);">Sort:</label>
                        <select id="sortSelect" class="sort-select">
                            <option value="default">Featured</option>
                            <option value="price-asc">Price: Low to High</option>
                            <option value="price-desc">Price: High to Low</option>
                            <option value="rating">Top Rated</option>
                        </select>
                    </div>
                </div>
                <div class="products-grid" id="productsGrid"></div>
            </div>
        </section>

        <!-- DEAL -->
        <section class="section" id="deals">
            <div class="container">
                <div class="section-header">
                    <div>
                        <h2>Deal of the Day</h2>
                        <p>Exclusive offers for a limited time</p>
                    </div>
                </div>
                <div class="deal-wrap">
                    <div class="deal-img">
                        <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=800&q=80" alt="MacBook Air M2">
                    </div>
                    <div class="deal-content">
                        <span class="tag"><i class="fas fa-bolt"></i> Flash Sale</span>
                        <h3>MacBook Air M2</h3>
                        <p class="desc">Thin, light, and incredibly powerful — the M2 chip redefines everyday performance with 18-hour battery life.</p>
                        <div><span class="price-big">$999 <span class="old">$1,199</span></span></div>
                        <p style="font-size:13px;color:var(--text-muted);margin-top:8px;">Only <strong style="color:var(--accent-hover);">12</strong> items left — 75% claimed</p>
                        <div class="stock-bar"><div class="stock-bar-fill"></div></div>
                        <div class="timer-grid">
                            <div class="timer-box"><div class="num" id="dealDays">0</div><div class="label">Days</div></div>
                            <div class="timer-box"><div class="num" id="dealHours">00</div><div class="label">Hours</div></div>
                            <div class="timer-box"><div class="num" id="dealMinutes">00</div><div class="label">Mins</div></div>
                            <div class="timer-box"><div class="num" id="dealSeconds">00</div><div class="label">Secs</div></div>
                        </div>
                        <button class="btn btn-primary" id="buyDeal" style="align-self:flex-start;"><i class="fas fa-cart-plus"></i> Add Deal to Cart</button>
                    </div>
                </div>
            </div>
        </section>

        <!-- TESTIMONIALS -->
        <section class="section" id="testimonials">
            <div class="container">
                <div class="section-header">
                    <div>
                        <h2>Customer Reviews</h2>
                        <p>Real feedback from our community</p>
                    </div>
                </div>
                <div class="testimonials-scroll" id="testimonialsList"></div>
            </div>
        </section>

        <!-- NEWSLETTER -->
        <section class="section">
            <div class="container">
                <div class="newsletter-wrap">
                    <div>
                        <h3>Stay in the Loop</h3>
                        <p>Get early access to drops, deals, and product updates.</p>
                    </div>
                    <form id="newsletterForm">
                        <input type="email" id="newsletterEmail" placeholder="Enter your email" required />
                        <button type="submit" class="btn btn-primary">Subscribe</button>
                    </form>
                </div>
            </div>
        </section>
    </main>

    <!-- FOOTER -->
    <footer>
        <div class="container">
            <div class="footer-grid">
                <div class="brand-col">
                    <a class="brand" href="#" style="color:var(--text-main);">
                        <div class="brand-icon"><i class="fas fa-cube"></i></div>
                        <span>Nexus<span class="accent">Shop</span></span>
                    </a>
                    <p>Curated tech, apparel, and everyday essentials designed to elevate your routine.</p>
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
                &copy; <span id="year"></span> NexusShop • <strong>Version 4.0.1</strong> • All rights reserved.
            </div>
        </div>
    </footer>

    <!-- CART DRAWER -->
    <div class="drawer-overlay" id="drawerOverlay"></div>
    <aside class="cart-drawer" id="cartDrawer">
        <div class="drawer-header">
            <h3>Your Cart (<span id="drawerCount">0</span>)</h3>
            <button id="closeDrawer" style="font-size:18px;"><i class="fas fa-times"></i></button>
        </div>
        <div class="drawer-body" id="cartItemsBox"></div>
        <div class="drawer-footer">
            <div class="subtotal-row"><span>Subtotal</span><span id="cartSubtotal">$0.00</span></div>
            <button class="btn btn-primary" style="width:100%;" id="checkoutBtn"><i class="fas fa-lock"></i> Secure Checkout</button>
        </div>
    </aside>

    <!-- QUICK VIEW MODAL -->
    <div class="modal-overlay" id="modalOverlay">
        <div class="modal-card">
            <button class="modal-close" id="modalClose"><i class="fas fa-times"></i></button>
            <img id="modalImg" src="" alt="Preview">
            <div class="modal-info">
                <span id="modalCat" style="font-size:11px;font-weight:700;color:var(--accent-hover);text-transform:uppercase;"></span>
                <h3 id="modalTitle" style="font-size:21px;font-weight:800;"></h3>
                <div id="modalRating" style="color:var(--warning);font-size:13.5px;"></div>
                <p id="modalDesc" style="color:var(--text-muted);font-size:14px;"></p>
                <div id="modalPrice" style="font-size:25px;font-weight:800;margin:6px 0 10px;"></div>
                <button class="btn btn-primary" id="modalAddBtn"><i class="fas fa-cart-plus"></i> Add to Cart</button>
            </div>
        </div>
    </div>

    <!-- TOAST -->
    <div class="toast" id="toast"><i class="fas fa-check-circle"></i><span id="toastMsg">Added to cart</span></div>

    <script>
        const categories = [
            { name: 'Electronics', count: 124, icon: 'fa-laptop' },
            { name: 'Apparel', count: 86, icon: 'fa-shirt' },
            { name: 'Accessories', count: 210, icon: 'fa-watch' },
            { name: 'Home', count: 64, icon: 'fa-couch' },
            { name: 'Gaming', count: 42, icon: 'fa-gamepad' },
            { name: 'Audio', count: 58, icon: 'fa-headphones' }
        ];

        const products = [
            { id: 1, name: 'AeroPods Pro', category: 'Audio', price: 199, oldPrice: 249, rating: 4.8, reviews: 132, badge: 'Sale', desc: 'Active noise cancelling wireless earbuds with spatial audio.', img: 'https://images.unsplash.com/photo-1600294037681-c80b4cb5b434?auto=format&fit=crop&w=600&q=80' },
            { id: 2, name: 'Nova Mechanical Keyboard', category: 'Electronics', price: 129, oldPrice: null, rating: 4.9, reviews: 98, badge: 'New', desc: 'Hot-swappable tactile mechanical keyboard with RGB backlight.', img: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?auto=format&fit=crop&w=600&q=80' },
            { id: 3, name: 'Everyday Hoodie', category: 'Apparel', price: 59, oldPrice: 79, rating: 4.6, reviews: 74, badge: 'Sale', desc: 'Ultra-soft organic cotton hoodie for all-day comfort.', img: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=600&q=80' },
            { id: 4, name: 'Smart Watch S2', category: 'Accessories', price: 249, oldPrice: null, rating: 4.7, reviews: 156, badge: '', desc: 'AMOLED fitness smartwatch with heart-rate & GPS tracking.', img: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=600&q=80' },
            { id: 5, name: 'Minimal Desk Lamp', category: 'Home', price: 39, oldPrice: 49, rating: 4.5, reviews: 41, badge: 'Sale', desc: 'Eye-caring LED desk lamp with stepless dimming.', img: 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=600&q=80' },
            { id: 6, name: 'Pro Wireless Mouse', category: 'Gaming', price: 89, oldPrice: null, rating: 4.8, reviews: 112, badge: 'New', desc: '26K DPI ultra-lightweight esports wireless mouse.', img: 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?auto=format&fit=crop&w=600&q=80' },
            { id: 7, name: '4K Action Cam', category: 'Electronics', price: 299, oldPrice: 349, rating: 4.7, reviews: 63, badge: 'Sale', desc: 'Waterproof 4K60 action camera with dual screens.', img: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80' },
            { id: 8, name: 'Canvas Backpack', category: 'Accessories', price: 69, oldPrice: null, rating: 4.6, reviews: 88, badge: '', desc: 'Water-resistant vintage canvas backpack with laptop sleeve.', img: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80' }
        ];

        const testimonials = [
            { quote: 'The quality exceeded my expectations. Fast shipping and great packaging.', name: 'Aarav Sharma', role: 'Verified Buyer', avatar: 'https://i.pravatar.cc/100?img=12' },
            { quote: 'NexusShop makes checkout effortless and the support team is super responsive.', name: 'Priya Nair', role: 'Verified Buyer', avatar: 'https://i.pravatar.cc/100?img=32' },
            { quote: 'I keep coming back for the deals. Everything feels curated and trustworthy.', name: 'Daniel Kim', role: 'Verified Buyer', avatar: 'https://i.pravatar.cc/100?img=45' }
        ];

        let cart = [];
        let wishlist = new Set();
        let currentCategory = 'All';
        let currentSort = 'default';
        let quickViewProduct = null;

        function renderCategories() {
            const grid = document.getElementById('categoriesGrid');
            grid.innerHTML = categories.map(c => `
                <div class="cat-card ${currentCategory === c.name ? 'active' : ''}" data-cat="${c.name}">
                    <div class="icon-wrap"><i class="fas ${c.icon}"></i></div>
                    <h4>${c.name}</h4>
                    <div class="count">${c.count} items</div>
                </div>
            `).join('');

            grid.querySelectorAll('.cat-card').forEach(card => {
                card.addEventListener('click', () => {
                    const cat = card.dataset.cat;
                    currentCategory = (currentCategory === cat) ? 'All' : cat;
                    updateFilterUI();
                    renderProducts();
                    document.getElementById('products').scrollIntoView({ behavior: 'smooth' });
                });
            });
        }

        function updateFilterUI() {
            document.querySelectorAll('.cat-card').forEach(c => {
                c.classList.toggle('active', c.dataset.cat === currentCategory);
            });
            const box = document.getElementById('activeFilterBox');
            box.innerHTML = currentCategory === 'All'
                ? `<span class="active-filter-pill"><i class="fas fa-filter"></i> All Categories</span>`
                : `<span class="active-filter-pill"><i class="fas fa-filter"></i> ${currentCategory} <button onclick="clearCategory()" style="margin-left:4px;font-weight:800;">✕</button></span>`;
        }

        window.clearCategory = function() {
            currentCategory = 'All';
            updateFilterUI();
            renderProducts();
        };

        function getFilteredProducts() {
            let list = [...products];
            if (currentCategory !== 'All') list = list.filter(p => p.category === currentCategory);
            const q = document.getElementById('searchInput').value.trim().toLowerCase();
            if (q) list = list.filter(p => p.name.toLowerCase().includes(q) || p.category.toLowerCase().includes(q));
            if (currentSort === 'price-asc') list.sort((a, b) => a.price - b.price);
            if (currentSort === 'price-desc') list.sort((a, b) => b.price - a.price);
            if (currentSort === 'rating') list.sort((a, b) => b.rating - a.rating);
            return list;
        }

        function renderProducts() {
            const grid = document.getElementById('productsGrid');
            const list = getFilteredProducts();
            if (!list.length) {
                grid.innerHTML = `<p style="grid-column:1/-1;text-align:center;color:var(--text-muted);padding:40px 0;">No products found.</p>`;
                return;
            }
            grid.innerHTML = list.map(p => `
                <article class="product-card">
                    <div class="img-wrap" onclick="openQuickView(${p.id})">
                        <img src="${p.img}" alt="${p.name}" loading="lazy">
                        ${p.badge ? `<span class="badge ${p.badge === 'Sale' ? 'sale' : ''}">${p.badge}</span>` : ''}
                        <button class="wish-btn ${wishlist.has(p.id) ? 'active' : ''}" data-wish="${p.id}">
                            <i class="${wishlist.has(p.id) ? 'fas' : 'far'} fa-heart"></i>
                        </button>
                    </div>
                    <div class="body">
                        <span class="category-tag">${p.category}</span>
                        <h5 onclick="openQuickView(${p.id})">${p.name}</h5>
                        <div class="rating"><i class="fas fa-star"></i> <span>${p.rating} (${p.reviews})</span></div>
                        <div class="price-row">
                            <span class="price">$${p.price}</span>
                            ${p.oldPrice ? `<span class="old-price">$${p.oldPrice}</span>` : ''}
                        </div>
                    </div>
                    <div class="footer">
                        <button class="add-btn" data-add="${p.id}"><i class="fas fa-cart-plus"></i> Add to Cart</button>
                    </div>
                </article>
            `).join('');

            grid.querySelectorAll('[data-add]').forEach(btn => {
                btn.addEventListener('click', () => addToCart(Number(btn.dataset.add), btn));
            });
            grid.querySelectorAll('[data-wish]').forEach(btn => {
                btn.addEventListener('click', (e) => {
                    e.stopPropagation();
                    toggleWishlist(Number(btn.dataset.wish));
                });
            });
        }

        function renderTestimonials() {
            document.getElementById('testimonialsList').innerHTML = testimonials.map(t => `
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

        function addToCart(id, btn = null) {
            const prod = products.find(p => p.id === id);
            if (!prod) return;
            const existing = cart.find(item => item.id === id);
            if (existing) existing.qty++;
            else cart.push({ ...prod, qty: 1 });
            updateCartUI();
            if (btn) {
                btn.classList.add('added');
                btn.innerHTML = '<i class="fas fa-check"></i> Added';
                setTimeout(() => {
                    btn.classList.remove('added');
                    btn.innerHTML = '<i class="fas fa-cart-plus"></i> Add to Cart';
                }, 1000);
            }
            showToast(`${prod.name} added to cart`);
        }

        function updateCartUI() {
            const totalQty = cart.reduce((s, i) => s + i.qty, 0);
            document.getElementById('cartCount').textContent = totalQty;
            document.getElementById('drawerCount').textContent = totalQty;
            const box = document.getElementById('cartItemsBox');
            if (!cart.length) {
                box.innerHTML = `<div class="empty-cart"><i class="fas fa-shopping-bag" style="font-size:32px;opacity:0.4;margin-bottom:8px;"></i><p>Your cart is empty.</p></div>`;
                document.getElementById('cartSubtotal').textContent = '$0.00';
                return;
            }
            box.innerHTML = cart.map(item => `
                <div class="cart-item">
                    <img src="${item.img}" alt="${item.name}">
                    <div class="cart-item-info">
                        <h6>${item.name}</h6>
                        <p>$${item.price}</p>
                        <div class="qty-controls">
                            <button class="qty-btn" onclick="changeQty(${item.id}, -1)">−</button>
                            <span style="font-size:12.5px;font-weight:700;">${item.qty}</span>
                            <button class="qty-btn" onclick="changeQty(${item.id}, 1)">+</button>
                        </div>
                    </div>
                    <button class="remove-btn" onclick="removeFromCart(${item.id})"><i class="fas fa-trash-can"></i></button>
                </div>
            `).join('');
            const subtotal = cart.reduce((s, i) => s + i.price * i.qty, 0);
            document.getElementById('cartSubtotal').textContent = `$${subtotal.toFixed(2)}`;
        }

        window.changeQty = function(id, delta) {
            const item = cart.find(i => i.id === id);
            if (!item) return;
            item.qty += delta;
            if (item.qty <= 0) cart = cart.filter(i => i.id !== id);
            updateCartUI();
        };

        window.removeFromCart = function(id) {
            cart = cart.filter(i => i.id !== id);
            updateCartUI();
            showToast('Removed from cart');
        };

        function toggleWishlist(id) {
            if (wishlist.has(id)) { wishlist.delete(id); showToast('Removed from wishlist'); }
            else { wishlist.add(id); showToast('Saved to wishlist'); }
            document.getElementById('wishCount').textContent = wishlist.size;
            renderProducts();
        }

        window.openQuickView = function(id) {
            const p = products.find(x => x.id === id);
            if (!p) return;
            quickViewProduct = p;
            document.getElementById('modalImg').src = p.img;
            document.getElementById('modalCat').textContent = p.category;
            document.getElementById('modalTitle').textContent = p.name;
            document.getElementById('modalRating').innerHTML = `<i class="fas fa-star"></i> ${p.rating} (${p.reviews} reviews)`;
            document.getElementById('modalDesc').textContent = p.desc;
            document.getElementById('modalPrice').innerHTML = `$${p.price}`;
            document.getElementById('modalOverlay').classList.add('open');
        };

        function startDealTimer() {
            const end = Date.now() + 24 * 60 * 60 * 1000;
            function tick() {
                const diff = Math.max(0, end - Date.now());
                document.getElementById('dealDays').textContent = Math.floor(diff / 86400000);
                document.getElementById('dealHours').textContent = String(Math.floor((diff % 86400000) / 3600000)).padStart(2, '0');
                document.getElementById('dealMinutes').textContent = String(Math.floor((diff % 3600000) / 60000)).padStart(2, '0');
                document.getElementById('dealSeconds').textContent = String(Math.floor((diff % 60000) / 1000)).padStart(2, '0');
            }
            tick();
            setInterval(tick, 1000);
        }

        function showToast(msg) {
            const toast = document.getElementById('toast');
            document.getElementById('toastMsg').textContent = msg;
            toast.classList.add('show');
            clearTimeout(window._toastTimer);
            window._toastTimer = setTimeout(() => toast.classList.remove('show'), 2000);
        }

        document.addEventListener('DOMContentLoaded', () => {
            document.getElementById('year').textContent = new Date().getFullYear();
            renderCategories();
            renderProducts();
            renderTestimonials();
            startDealTimer();
            updateCartUI();

            document.getElementById('mobileToggle').addEventListener('click', () => {
                document.getElementById('mobileMenu').classList.toggle('open');
            });
            document.getElementById('searchBtn').addEventListener('click', renderProducts);
            document.getElementById('searchInput').addEventListener('input', renderProducts);
            document.getElementById('sortSelect').addEventListener('change', (e) => {
                currentSort = e.target.value;
                renderProducts();
            });
            document.getElementById('shopNow').addEventListener('click', () => {
                document.getElementById('products').scrollIntoView({ behavior: 'smooth' });
            });
            document.getElementById('exploreDeals').addEventListener('click', () => {
                document.getElementById('deals').scrollIntoView({ behavior: 'smooth' });
            });
            document.getElementById('buyDeal').addEventListener('click', () => {
                const existing = cart.find(i => i.id === 999);
                if (existing) existing.qty++;
                else cart.push({
                    id: 999, name: 'MacBook Air M2 (Deal)', category: 'Electronics',
                    price: 999, oldPrice: 1199, qty: 1,
                    img: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=600&q=80'
                });
                updateCartUI();
                showToast('MacBook Air M2 Deal added to cart');
                openDrawer();
            });

            function openDrawer() {
                document.getElementById('cartDrawer').classList.add('open');
                document.getElementById('drawerOverlay').classList.add('open');
            }
            function closeDrawer() {
                document.getElementById('cartDrawer').classList.remove('open');
                document.getElementById('drawerOverlay').classList.remove('open');
            }
            document.getElementById('cartBtn').addEventListener('click', openDrawer);
            document.getElementById('closeDrawer').addEventListener('click', closeDrawer);
            document.getElementById('drawerOverlay').addEventListener('click', closeDrawer);

            document.getElementById('checkoutBtn').addEventListener('click', () => {
                if (!cart.length) { showToast('Your cart is empty'); return; }
                showToast('Order placed successfully!');
                cart = [];
                updateCartUI();
                closeDrawer();
            });

            document.getElementById('modalClose').addEventListener('click', () => {
                document.getElementById('modalOverlay').classList.remove('open');
            });
            document.getElementById('modalOverlay').addEventListener('click', (e) => {
                if (e.target.id === 'modalOverlay') document.getElementById('modalOverlay').classList.remove('open');
            });
            document.getElementById('modalAddBtn').addEventListener('click', () => {
                if (quickViewProduct) addToCart(quickViewProduct.id);
                document.getElementById('modalOverlay').classList.remove('open');
            });

            document.getElementById('themeToggle').addEventListener('click', () => {
                const html = document.documentElement;
                const isDark = html.getAttribute('data-theme') === 'dark';
                html.setAttribute('data-theme', isDark ? 'light' : 'dark');
                document.querySelector('#themeToggle i').className = isDark ? 'fas fa-moon' : 'fas fa-sun';
            });

            document.getElementById('newsletterForm').addEventListener('submit', (e) => {
                e.preventDefault();
                document.getElementById('newsletterEmail').value = '';
                showToast('Thanks! You are subscribed.');
            });
        });
    </script>
</body>
</html>
