<!-- ========================================== -->
<!-- NexusShop - UI Version 4.0 (Aurora UI)     -->
<!-- ========================================== -->
<!doctype html>
<html lang="en" data-theme="light">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>NexusShop — Next-Gen E-Commerce</title>

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

    <style>
        /* ========== DESIGN TOKENS ========== */
        :root {
            --bg: #f4f7fb;
            --bg-card: #ffffff;
            --bg-elevated: #ffffff;
            --primary: #0f172a;
            --primary-soft: #1e293b;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --text-light: #94a3b8;
            --accent: #10b981;
            --accent-hover: #059669;
            --accent-soft: #ecfdf5;
            --secondary: #6366f1;
            --secondary-soft: #eef2ff;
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
            --bg-elevated: #1e293b;
            --primary: #f8fafc;
            --primary-soft: #1e293b;
            --text-main: #f1f5f9;
            --text-muted: #94a3b8;
            --text-light: #64748b;
            --surface: #1e293b;
            --accent-soft: rgba(16, 185, 129, 0.12);
            --secondary-soft: rgba(99, 102, 241, 0.15);
            --shadow-sm: 0 2px 8px rgba(0,0,0,0.3);
            --shadow: 0 10px 30px rgba(0,0,0,0.45);
        }

        /* ========== RESET & BASE ========== */
        * { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; -webkit-text-size-adjust: 100%; }
        body {
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            background: var(--bg);
            color: var(--text-main);
            line-height: 1.6;
            -webkit-font-smoothing: antialiased;
            transition: background 0.3s ease, color 0.3s ease;
            overflow-x: hidden;
        }
        a { color: inherit; text-decoration: none; }
        img { display: block; max-width: 100%; }
        button { cursor: pointer; font-family: inherit; border: none; background: none; color: inherit; }
        input, select { font-family: inherit; }
        .container { width: 100%; max-width: var(--container); margin: 0 auto; padding: 0 20px; }
        :focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; border-radius: 4px; }

        /* ========== TOP ANNOUNCEMENT BAR ========== */
        .promo-bar {
            background: linear-gradient(90deg, #0f172a, #1e293b, #0f172a);
            color: #e2e8f0;
            font-size: 12.5px;
            padding: 8px 0;
            overflow: hidden;
            white-space: nowrap;
            position: relative;
            border-bottom: 1px solid rgba(255,255,255,0.06);
        }
        .promo-track {
            display: inline-flex;
            gap: 48px;
            animation: marquee 22s linear infinite;
        }
        .promo-track span { display: inline-flex; align-items: center; gap: 8px; }
        .promo-track i { color: var(--accent); }
        @keyframes marquee {
            0% { transform: translateX(0); }
            100% { transform: translateX(-50%); }
        }

        /* ========== BUTTONS ========== */
        .btn {
            display: inline-flex; align-items: center; justify-content: center; gap: 8px;
            padding: 12px 24px; border-radius: var(--radius-sm);
            font-weight: 600; font-size: 14px; transition: var(--transition);
            border: 2px solid transparent; white-space: nowrap;
        }
        .btn-primary { background: var(--accent); color: #fff; border-color: var(--accent); }
        .btn-primary:hover { background: var(--accent-hover); border-color: var(--accent-hover); transform: translateY(-2px); box-shadow: 0 8px 22px rgba(16,185,129,0.35); }
        .btn-ghost { background: rgba(255,255,255,0.12); color: #fff; border-color: rgba(255,255,255,0.24); backdrop-filter: blur(10px); }
        .btn-ghost:hover { background: rgba(255,255,255,0.22); border-color: rgba(255,255,255,0.45); transform: translateY(-2px); }
        .btn-outline { background: var(--bg-card); color: var(--text-main); border-color: var(--surface); }
        .btn-outline:hover { border-color: var(--accent); color: var(--accent-hover); }

        /* ========== HEADER ========== */
        header {
            position: sticky; top: 0; z-index: 90;
            background: rgba(15, 23, 42, 0.94);
            backdrop-filter: blur(14px);
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }
        .header-inner { display: flex; align-items: center; justify-content: space-between; gap: 14px; padding: 12px 0; }
        .brand { display: flex; align-items: center; gap: 10px; font-family: 'Plus Jakarta Sans', sans-serif; font-weight: 800; font-size: 22px; color: #fff; letter-spacing: -0.5px; }
        .brand .accent { color: var(--accent); }
        .brand-icon {
            width: 36px; height: 36px; border-radius: 10px;
            background: linear-gradient(135deg, var(--accent), #34d399);
            display: grid; place-items: center; color: #0f172a; font-size: 18px;
            box-shadow: 0 4px 14px rgba(16,185,129,0.4);
        }

        nav.main-nav ul { display: flex; gap: 4px; list-style: none; align-items: center; }
        nav.main-nav li a { display: flex; align-items: center; gap: 6px; padding: 8px 14px; border-radius: var(--radius-sm); font-weight: 500; font-size: 14px; color: #94a3b8; transition: var(--transition); }
        nav.main-nav li a:hover, nav.main-nav li a.active { background: rgba(255,255,255,0.1); color: #fff; }

        .header-actions { display: flex; align-items: center; gap: 6px; }
        .icon-btn { width: 40px; height: 40px; display: grid; place-items: center; border-radius: 50%; font-size: 17px; color: #cbd5e1; transition: var(--transition); position: relative; }
        .icon-btn:hover { background: rgba(255,255,255,0.12); color: #fff; }
        .badge-dot { position: absolute; top: 2px; right: 2px; background: var(--accent); color: #0f172a; font-size: 11px; font-weight: 800; min-width: 18px; height: 18px; padding: 0 4px; border-radius: 999px; display: grid; place-items: center; border: 2px solid #0f172a; }

        .search-wrap { display: flex; align-items: center; background: rgba(255,255,255,0.1); border-radius: var(--radius-sm); padding: 0 10px 0 14px; transition: var(--transition); border: 1px solid transparent; }
        .search-wrap:focus-within { border-color: var(--accent); background: rgba(255,255,255,0.16); }
        .search-wrap input { border: 0; background: transparent; outline: none; width: 190px; padding: 9px 0; font-size: 13.5px; color: #fff; }
        .search-wrap input::placeholder { color: #94a3b8; }
        .search-wrap button { padding: 8px 0 8px 8px; color: #94a3b8; }
        .search-wrap button:hover { color: var(--accent); }

        .mobile-toggle { display: none; width: 40px; height: 40px; border-radius: var(--radius-sm); font-size: 18px; background: rgba(255,255,255,0.1); color: #fff; }
        #mobileMenu { display: none; background: #1e293b; padding: 12px 0 20px; border-top: 1px solid rgba(255,255,255,0.06); }
        #mobileMenu.open { display: block; }
        #mobileMenu ul { list-style: none; display: flex; flex-direction: column; gap: 4px; }
        #mobileMenu ul li a { display: flex; align-items: center; gap: 12px; padding: 12px 16px; border-radius: var(--radius-sm); font-weight: 500; color: #cbd5e1; }
        #mobileMenu ul li a:hover { background: rgba(255,255,255,0.06); color: #fff; }
        #mobileMenu ul li a i { width: 20px; color: var(--accent); }

        /* ========== HERO ========== */
        .hero { position: relative; display: flex; align-items: center; min-height: 520px; border-radius: 24px; overflow: hidden; margin: 24px auto 0; max-width: var(--container); background: #0f172a; box-shadow: var(--shadow); }
        .hero::before { content: ''; position: absolute; inset: 0; background: url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1500&q=80') center/cover no-repeat; opacity: 0.42; mix-blend-mode: overlay; }
        .hero::after { content: ''; position: absolute; inset: 0; background: linear-gradient(100deg, #0f172a 15%, rgba(15,23,42,0.75) 55%, rgba(16,185,129,0.25) 100%); }
        .hero .container { position: relative; z-index: 1; padding: 48px 56px; display: flex; justify-content: space-between; align-items: center; gap: 32px; flex-wrap: wrap; }
        .hero-copy { max-width: 580px; }
        .hero .badge { display: inline-flex; align-items: center; gap: 8px; background: rgba(16,185,129,0.18); color: #34d399; border: 1px solid rgba(16,185,129,0.35); padding: 6px 14px; border-radius: 999px; font-weight: 600; font-size: 12.5px; margin-bottom: 18px; }
        .hero h1 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 50px; font-weight: 800; color: #fff; line-height: 1.12; margin-bottom: 16px; letter-spacing: -1px; }
        .hero h1 span { background: linear-gradient(90deg, #34d399, #10b981); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .hero p { color: #cbd5e1; font-size: 16.5px; margin-bottom: 28px; }
        .hero .actions { display: flex; gap: 12px; flex-wrap: wrap; }

        .hero-stats { display: flex; gap: 14px; flex-wrap: wrap; z-index: 1; }
        .stat-card {
            background: rgba(255,255,255,0.08); backdrop-filter: blur(12px);
            border: 1px solid rgba(255,255,255,0.14); border-radius: 14px;
            padding: 16px 20px; color: #fff; min-width: 120px; text-align: center;
        }
        .stat-card strong { display: block; font-size: 22px; font-weight: 800; color: #34d399; }
        .stat-card span { font-size: 12px; color: #cbd5e1; }

        /* ========== TRUST STRIP ========== */
        .trust-strip {
            display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px;
            margin-top: 24px;
        }
        .trust-item {
            background: var(--bg-card); border: 1px solid var(--surface);
            border-radius: var(--radius); padding: 18px 20px;
            display: flex; align-items: center; gap: 14px; box-shadow: var(--shadow-sm);
            transition: var(--transition);
        }
        .trust-item:hover { transform: translateY(-2px); border-color: var(--accent); }
        .trust-item i {
            width: 44px; height: 44px; border-radius: 12px;
            background: var(--accent-soft); color: var(--accent-hover);
            display: grid; place-items: center; font-size: 18px; flex-shrink: 0;
        }
        .trust-item h5 { font-size: 14px; font-weight: 700; }
        .trust-item p { font-size: 12.5px; color: var(--text-muted); }

        /* ========== SECTION ========== */
        .section { padding: 52px 0; }
        .section-header { display: flex; align-items: flex-end; justify-content: space-between; gap: 16px; margin-bottom: 28px; flex-wrap: wrap; }
        .section-header .title-group h2 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 28px; font-weight: 800; color: var(--text-main); }
        .section-header .title-group p { color: var(--text-muted); margin-top: 4px; font-size: 14px; }
        .view-all { font-weight: 600; color: var(--accent-hover); display: inline-flex; align-items: center; gap: 6px; font-size: 14px; transition: var(--transition); }
        .view-all:hover { gap: 10px; }

        /* ========== CATEGORIES ========== */
        .categories-grid { display: grid; grid-template-columns: repeat(6, 1fr); gap: 16px; }
        .cat-card {
            background: var(--bg-card); border-radius: var(--radius);
            padding: 22px 14px; text-align: center; box-shadow: var(--shadow-sm);
            transition: var(--transition); cursor: pointer; border: 2px solid var(--surface);
            position: relative;
        }
        .cat-card:hover, .cat-card.active {
            transform: translateY(-4px); box-shadow: var(--shadow-hover);
            border-color: var(--accent);
        }
        .cat-card.active { background: var(--accent-soft); }
        .cat-card .icon-wrap {
            width: 52px; height: 52px; border-radius: 14px;
            background: var(--accent-soft); display: grid; place-items: center;
            margin: 0 auto 12px; font-size: 20px; color: var(--accent-hover);
            transition: var(--transition);
        }
        .cat-card:hover .icon-wrap, .cat-card.active .icon-wrap { background: var(--accent); color: #fff; }
        .cat-card h4 { font-size: 14px; font-weight: 700; color: var(--text-main); }
        .cat-card .count { font-size: 12px; color: var(--text-muted); margin-top: 2px; }

        /* ========== FILTER BAR ========== */
        .filter-bar {
            display: flex; align-items: center; justify-content: space-between;
            gap: 12px; flex-wrap: wrap; margin-bottom: 22px;
            background: var(--bg-card); border: 1px solid var(--surface);
            border-radius: var(--radius); padding: 12px 18px;
        }
        .active-filter-pill {
            display: inline-flex; align-items: center; gap: 8px;
            background: var(--accent-soft); color: var(--accent-hover);
            padding: 6px 14px; border-radius: 999px; font-size: 13px; font-weight: 600;
        }
        .filter-right { display: flex; align-items: center; gap: 12px; }
        .sort-select {
            background: var(--bg); color: var(--text-main);
            border: 1px solid var(--surface); border-radius: var(--radius-sm);
            padding: 8px 12px; font-size: 13.5px; font-weight: 500; outline: none;
        }

        /* ========== PRODUCTS ========== */
        .products-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
        .product-card {
            background: var(--bg-card); border-radius: var(--radius);
            overflow: hidden; box-shadow: var(--shadow-sm);
            transition: var(--transition); display: flex; flex-direction: column;
            border: 1px solid var(--surface); position: relative;
        }
        .product-card:hover { transform: translateY(-6px); box-shadow: var(--shadow-hover); border-color: var(--accent); }
        .product-card .img-wrap { position: relative; overflow: hidden; background: var(--bg); aspect-ratio: 1 / 1; cursor: pointer; }
        .product-card .img-wrap img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.5s ease; }
        .product-card:hover .img-wrap img { transform: scale(1.08); }
        .product-card .badge { position: absolute; top: 12px; left: 12px; background: var(--primary); color: var(--bg-card); padding: 5px 11px; border-radius: 8px; font-size: 11px; font-weight: 800; letter-spacing: 0.4px; }
        [data-theme="light"] .product-card .badge { color: #fff; }
        .product-card .badge.sale { background: var(--accent); color: #fff; }
        .product-card .wish-btn {
            position: absolute; top: 12px; right: 12px; width: 36px; height: 36px;
            border-radius: 50%; background: rgba(255,255,255,0.92); display: grid; place-items: center;
            font-size: 14px; color: #64748b; box-shadow: 0 4px 12px rgba(0,0,0,0.12);
            transition: var(--transition);
        }
        .product-card .wish-btn:hover { transform: scale(1.12); color: #ef4444; }
        .product-card .wish-btn.active { color: #ef4444; background: #fee2e2; }
        .quick-view-tag {
            position: absolute; bottom: 10px; left: 50%; transform: translateX(-50%) translateY(12px);
            background: rgba(15, 23, 42, 0.88); color: #fff; padding: 6px 14px;
            border-radius: 999px; font-size: 12px; font-weight: 600;
            opacity: 0; transition: var(--transition); white-space: nowrap;
        }
        .product-card:hover .quick-view-tag { opacity: 1; transform: translateX(-50%) translateY(0); }

        .product-card .body { padding: 16px 16px 12px; flex: 1; display: flex; flex-direction: column; gap: 6px; }
        .product-card .body .category-tag { font-size: 11px; color: var(--accent-hover); text-transform: uppercase; letter-spacing: 0.5px; font-weight: 700; }
        .product-card .body h5 { font-size: 15px; font-weight: 700; line-height: 1.35; cursor: pointer; }
        .product-card .body h5:hover { color: var(--accent-hover); }
        .product-card .body .rating { display: flex; align-items: center; gap: 4px; font-size: 13px; color: var(--warning); }
        .product-card .body .rating span { color: var(--text-muted); font-weight: 500; font-size: 12px; }
        .product-card .body .price-row { display: flex; align-items: center; gap: 8px; margin-top: auto; padding-top: 6px; }
        .product-card .body .price { font-weight: 800; font-size: 19px; color: var(--text-main); }
        .product-card .body .old-price { color: var(--text-light); text-decoration: line-through; font-size: 13px; }
        .product-card .footer { padding: 0 16px 16px; }
        .product-card .footer .add-btn {
            width: 100%; padding: 11px; border-radius: var(--radius-sm);
            background: var(--bg); color: var(--text-main); font-weight: 700; font-size: 13.5px;
            transition: var(--transition); display: flex; align-items: center; justify-content: center; gap: 8px;
            border: 1px solid var(--surface);
        }
        .product-card .footer .add-btn:hover { background: var(--primary); color: var(--bg-card); border-color: var(--primary); }
        [data-theme="light"] .product-card .footer .add-btn:hover { background: #0f172a; color: #fff; }
        .product-card .footer .add-btn.added { background: var(--accent); color: #fff; border-color: var(--accent); }

        /* ========== DEAL ========== */
        .deal-wrap { display: flex; gap: 0; background: var(--bg-card); border-radius: 20px; overflow: hidden; box-shadow: var(--shadow); border: 1px solid var(--surface); }
        .deal-wrap .deal-img { flex: 0 0 48%; background: var(--bg); position: relative; }
        .deal-wrap .deal-img img { width: 100%; height: 100%; object-fit: cover; }
        .deal-wrap .deal-content { flex: 1; padding: 42px; display: flex; flex-direction: column; justify-content: center; }
        .deal-wrap .deal-content .tag { display: inline-flex; align-items: center; gap: 6px; background: rgba(245,158,11,0.15); color: #d97706; padding: 5px 12px; border-radius: 8px; font-size: 12px; font-weight: 700; align-self: flex-start; margin-bottom: 14px; }
        .deal-wrap .deal-content h3 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 30px; font-weight: 800; margin-bottom: 8px; }
        .deal-wrap .deal-content .desc { color: var(--text-muted); margin-bottom: 20px; font-size: 15px; }
        .deal-wrap .deal-content .price-big { font-size: 34px; font-weight: 800; color: var(--text-main); }
        .deal-wrap .deal-content .price-big .old { font-size: 19px; font-weight: 500; color: var(--text-light); text-decoration: line-through; margin-left: 10px; }
        .stock-bar-wrap { margin: 14px 0 20px; }
        .stock-bar-wrap p { font-size: 13.5px; color: var(--text-muted); margin-bottom: 6px; }
        .stock-bar-wrap strong { color: var(--accent-hover); }
        .stock-bar { height: 8px; background: var(--surface); border-radius: 999px; overflow: hidden; }
        .stock-bar-fill { height: 100%; width: 75%; background: linear-gradient(90deg, var(--accent), #34d399); border-radius: 999px; }
        .timer-grid { display: flex; gap: 12px; margin-bottom: 24px; }
        .timer-box { background: var(--bg); padding: 10px 16px; border-radius: var(--radius-sm); min-width: 72px; text-align: center; border: 1px solid var(--surface); }
        .timer-box .num { font-size: 24px; font-weight: 800; color: var(--text-main); line-height: 1.2; }
        .timer-box .label { font-size: 11px; color: var(--text-muted); font-weight: 600; }

        /* ========== TESTIMONIALS ========== */
        .testimonials-scroll { display: flex; gap: 20px; overflow-x: auto; padding-bottom: 20px; scroll-snap-type: x mandatory; }
        .testimonials-scroll::-webkit-scrollbar { height: 6px; }
        .testimonials-scroll::-webkit-scrollbar-thumb { background: var(--surface); border-radius: 999px; }
        .testimonial-card { flex: 0 0 340px; background: var(--bg-card); border-radius: var(--radius); padding: 28px; box-shadow: var(--shadow-sm); scroll-snap-align: start; border: 1px solid var(--surface); }
        .testimonial-card .stars { color: var(--warning); font-size: 16px; margin-bottom: 12px; }
        .testimonial-card blockquote { font-size: 14.5px; line-height: 1.65; color: var(--text-main); margin-bottom: 20px; font-weight: 500; }
        .testimonial-card .author { display: flex; align-items: center; gap: 12px; }
        .testimonial-card .author .avatar { width: 44px; height: 44px; border-radius: 50%; object-fit: cover; }
        .testimonial-card .author .name { font-weight: 700; font-size: 14px; }
        .testimonial-card .author .role { font-size: 12px; color: var(--text-muted); }

        /* ========== NEWSLETTER ========== */
        .newsletter-wrap {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 60%, #064e3b 100%);
            border-radius: 20px; padding: 48px; color: #fff;
            display: flex; align-items: center; justify-content: space-between;
            gap: 32px; flex-wrap: wrap; position: relative; overflow: hidden;
        }
        .newsletter-wrap .text { position: relative; z-index: 1; }
        .newsletter-wrap .text h3 { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 28px; font-weight: 800; margin-bottom: 6px; }
        .newsletter-wrap .text p { color: #cbd5e1; font-size: 15px; }
        .newsletter-wrap form { display: flex; gap: 10px; flex: 1; max-width: 480px; position: relative; z-index: 1; }
        .newsletter-wrap form input { flex: 1; padding: 14px 20px; border-radius: var(--radius-sm); border: 1px solid rgba(255,255,255,0.2); font-size: 14px; background: rgba(255,255,255,0.08); color: #fff; outline: none; }
        .newsletter-wrap form input::placeholder { color: #94a3b8; }
        .newsletter-wrap form input:focus { border-color: var(--accent); background: rgba(255,255,255,0.14); }
        .newsletter-wrap form .btn { padding: 14px 28px; }
        #newsletterMsg { position: absolute; bottom: -28px; left: 0; font-size: 13px; font-weight: 500; color: #34d399; }

        /* ========== FOOTER ========== */
        footer { padding: 56px 0 28px; background: var(--bg-card); border-top: 1px solid var(--surface); margin-top: 56px; }
        .footer-grid { display: grid; grid-template-columns: 2fr 1fr 1fr 1fr; gap: 40px; margin-bottom: 40px; }
        .footer-grid .brand-col .brand { color: var(--text-main); font-size: 22px; margin-bottom: 12px; }
        .footer-grid .brand-col p { color: var(--text-muted); font-size: 14px; max-width: 280px; line-height: 1.6; }
        .footer-grid .brand-col .socials { display: flex; gap: 10px; margin-top: 20px; }
        .footer-grid .brand-col .socials a { width: 38px; height: 38px; border-radius: var(--radius-sm); background: var(--bg); display: grid; place-items: center; color: var(--text-muted); transition: var(--transition); }
        .footer-grid .brand-col .socials a:hover { background: var(--accent); color: #fff; }
        .footer-grid .col h5 { font-weight: 700; font-size: 15px; margin-bottom: 16px; color: var(--text-main); }
        .footer-grid .col ul { list-style: none; display: flex; flex-direction: column; gap: 10px; }
        .footer-grid .col ul li a { color: var(--text-muted); font-size: 14px; transition: var(--transition); }
        .footer-grid .col ul li a:hover { color: var(--accent-hover); }
        .footer-bottom { text-align: center; padding-top: 28px; border-top: 1px solid var(--surface); color: var(--text-muted); font-size: 13px; }

        /* ========== SLIDE-OUT CART DRAWER ========== */
        .drawer-overlay {
            position: fixed; inset: 0; background: rgba(15,23,42,0.55);
            backdrop-filter: blur(4px); z-index: 200; opacity: 0; pointer-events: none;
            transition: opacity 0.25s ease;
        }
        .drawer-overlay.open { opacity: 1; pointer-events: auto; }
        .cart-drawer {
            position: fixed; top: 0; right: 0; width: 400px; max-width: 92vw; height: 100vh;
            background: var(--bg-card); z-index: 210; box-shadow: -10px 0 40px rgba(0,0,0,0.2);
            transform: translateX(100%); transition: transform 0.3s cubic-bezier(0.4,0,0.2,1);
            display: flex; flex-direction: column;
        }
        .cart-drawer.open { transform: translateX(0); }
        .drawer-header { display: flex; align-items: center; justify-content: space-between; padding: 20px; border-bottom: 1px solid var(--surface); }
        .drawer-header h3 { font-size: 18px; font-weight: 800; }
        .drawer-body { flex: 1; overflow-y: auto; padding: 20px; display: flex; flex-direction: column; gap: 14px; }
        .cart-item {
            display: flex; gap: 12px; background: var(--bg); padding: 12px;
            border-radius: var(--radius-sm); border: 1px solid var(--surface);
            align-items: center;
        }
        .cart-item img { width: 58px; height: 58px; border-radius: 8px; object-fit: cover; }
        .cart-item-info { flex: 1; }
        .cart-item-info h6 { font-size: 14px; font-weight: 700; }
        .cart-item-info p { font-size: 13px; color: var(--accent-hover); font-weight: 700; }
        .qty-controls { display: flex; align-items: center; gap: 6px; margin-top: 4px; }
        .qty-btn { width: 24px; height: 24px; border-radius: 6px; background: var(--bg-card); border: 1px solid var(--surface); font-weight: 700; font-size: 13px; display: grid; place-items: center; }
        .remove-btn { color: var(--danger); font-size: 15px; padding: 6px; }
        .drawer-footer { padding: 20px; border-top: 1px solid var(--surface); background: var(--bg-card); }
        .subtotal-row { display: flex; justify-content: space-between; font-weight: 800; font-size: 18px; margin-bottom: 14px; }
        .empty-cart { text-align: center; color: var(--text-muted); padding: 48px 16px; font-size: 14px; }

        /* ========== QUICK VIEW MODAL ========== */
        .modal-overlay {
            position: fixed; inset: 0; background: rgba(15,23,42,0.65);
            backdrop-filter: blur(6px); z-index: 250; display: grid; place-items: center;
            opacity: 0; pointer-events: none; transition: opacity 0.25s ease; padding: 16px;
        }
        .modal-overlay.open { opacity: 1; pointer-events: auto; }
        .modal-card {
            background: var(--bg-card); border-radius: 20px; max-width: 720px; width: 100%;
            overflow: hidden; box-shadow: 0 24px 60px rgba(0,0,0,0.35);
            display: grid; grid-template-columns: 1fr 1fr; position: relative;
            transform: scale(0.96); transition: transform 0.25s ease;
        }
        .modal-overlay.open .modal-card { transform: scale(1); }
        .modal-card img { width: 100%; height: 100%; object-fit: cover; min-height: 280px; }
        .modal-info { padding: 28px; display: flex; flex-direction: column; gap: 10px; }
        .modal-close {
            position: absolute; top: 12px; right: 12px; width: 34px; height: 34px;
            border-radius: 50%; background: rgba(15,23,42,0.7); color: #fff; display: grid; place-items: center;
        }

        /* ========== TOAST ========== */
        .toast {
            position: fixed; bottom: 24px; right: 24px; background: #0f172a;
            color: #fff; padding: 12px 20px; border-radius: var(--radius-sm);
            box-shadow: 0 10px 30px rgba(0,0,0,0.25); font-size: 14px; font-weight: 500;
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
            .trust-strip { grid-template-columns: repeat(2, 1fr); }
        }
        @media (max-width: 992px) {
            .hero h1 { font-size: 38px; }
            .hero { margin: 16px 16px 0; border-radius: 18px; }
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
            .modal-card { grid-template-columns: 1fr; max-height: 90vh; overflow-y: auto; }
            .modal-card img { min-height: 200px; max-height: 240px; }
        }
        @media (max-width: 480px) {
            .products-grid { grid-template-columns: 1fr; }
            .categories-grid { grid-template-columns: repeat(2, 1fr); gap: 10px; }
            .hero { margin: 0; border-radius: 0; padding: 36px 0; }
            .hero h1 { font-size: 26px; }
            .container { padding: 0 16px; }
            .trust-strip { grid-template-columns: 1fr; }
            .timer-box { min-width: 56px; padding: 8px 10px; }
            .timer-box .num { font-size: 18px; }
            .section-header .title-group h2 { font-size: 22px; }
        }
    </style>
</head>

<body>

    <!-- ===== ANNOUNCEMENT MARQUEE ===== -->
    <div class="promo-bar" aria-hidden="true">
        <div class="promo-track">
            <span><i class="fas fa-truck-fast"></i> Free express shipping on orders over $75</span>
            <span><i class="fas fa-shield-halved"></i> 30-day hassle-free returns</span>
            <span><i class="fas fa-bolt"></i> Flash Sale: Up to 40% off MacBook Air M2</span>
            <span><i class="fas fa-headset"></i> 24/7 customer support</span>
            <span><i class="fas fa-truck-fast"></i> Free express shipping on orders over $75</span>
            <span><i class="fas fa-shield-halved"></i> 30-day hassle-free returns</span>
            <span><i class="fas fa-bolt"></i> Flash Sale: Up to 40% off MacBook Air M2</span>
            <span><i class="fas fa-headset"></i> 24/7 customer support</span>
        </div>
    </div>

    <!-- ===== HEADER ===== -->
    <header>
        <div class="container header-inner">
            <div style="display:flex;align-items:center;gap:10px;">
                <button class="mobile-toggle" id="mobileToggle" aria-label="Toggle menu">
                    <i class="fas fa-bars"></i>
                </button>
                <a class="brand" href="#">
                    <div class="brand-icon"><i class="fas fa-cube"></i></div>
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

            <div style="display:flex;align-items:center;gap:8px;">
                <div class="search-wrap" role="search">
                    <input type="search" id="searchInput" placeholder="Search products..." aria-label="Search" />
                    <button id="searchBtn" aria-label="Submit search"><i class="fas fa-search"></i></button>
                </div>

                <div class="header-actions">
                    <button class="icon-btn" id="themeToggle" title="Toggle Theme" aria-label="Toggle Theme"><i class="fas fa-moon"></i></button>
                    <button class="icon-btn" title="Account" aria-label="Account"><i class="far fa-user"></i></button>
                    <button class="icon-btn" title="Wishlist" id="wishlistBtn" aria-label="Wishlist">
                        <i class="far fa-heart"></i>
                        <span class="badge-dot" id="wishCount">0</span>
                    </button>
                    <button class="icon-btn" id="cartBtn" title="Cart" aria-label="Cart">
                        <i class="fas fa-shopping-bag"></i>
                        <span class="badge-dot" id="cartCount">0</span>
                    </button>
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
                </ul>
            </div>
        </div>
    </header>

    <!-- ===== MAIN ===== -->
    <main>

        <!-- HERO -->
        <section class="hero" aria-label="Hero banner">
            <div class="container">
                <div class="hero-copy">
                    <div class="badge"><i class="fas fa-bolt"></i> Premium Tech & Lifestyle</div>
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
        <section class="section" id="categories" aria-labelledby="cat-title">
            <div class="container">
                <div class="section-header">
                    <div class="title-group">
                        <h2 id="cat-title">Shop by Category</h2>
                        <p>Click a category to filter instantly</p>
                    </div>
                    <a href="#products" class="view-all">All Products <i class="fas fa-arrow-right"></i></a>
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
                </div>

                <div class="filter-bar">
                    <div id="activeFilterBox">
                        <span class="active-filter-pill"><i class="fas fa-filter"></i> All Categories</span>
                    </div>
                    <div class="filter-right">
                        <label for="sortSelect" style="font-size:13px;color:var(--text-muted);">Sort:</label>
                        <select id="sortSelect" class="sort-select">
                            <option value="default">Featured</option>
                            <option value="price-asc">Price: Low to High</option>
                            <option value="price-desc">Price: High to Low</option>
                            <option value="rating">Top Rated</option>
                        </select>
                    </div>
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
                        <p class="desc">Thin, light, and incredibly powerful — the M2 chip redefines everyday performance with 18-hour battery life.</p>
                        <div>
                            <span class="price-big">$999 <span class="old">$1,199</span></span>
                        </div>
                        <div class="stock-bar-wrap">
                            <p>Only <strong>12</strong> items left — 75% claimed</p>
                            <div class="stock-bar"><div class="stock-bar-fill"></div></div>
                        </div>
                        <div class="timer-grid" id="dealTimer">
                            <div class="timer-box"><div class="num" id="dealDays">0</div><div class="label">Days</div></div>
                            <div class="timer-box"><div class="num" id="dealHours">00</div><div class="label">Hours</div></div>
                            <div class="timer-box"><div class="num" id="dealMinutes">00</div><div class="label">Mins</div></div>
                            <div class="timer-box"><div class="num" id="dealSeconds">00</div><div class="label">Secs</div></div>
                        </div>
                        <button class="btn btn-primary" id="buyDeal" style="align-self:flex-start;">
                            <i class="fas fa-cart-plus"></i> Add Deal to Cart
                        </button>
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
                        <div class="brand-icon"><i class="fas fa-cube"></i></div>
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

    <!-- ===== SLIDE-OUT CART DRAWER ===== -->
    <div class="drawer-overlay" id="drawerOverlay"></div>
    <aside class="cart-drawer" id="cartDrawer" aria-label="Shopping cart">
        <div class="drawer-header">
            <h3>Your Cart (<span id="drawerCount">0</span>)</h3>
            <button class="icon-btn" id="closeDrawer" style="color:var(--text-main);"><i class="fas fa-times"></i></button>
        </div>
        <div class="drawer-body" id="cartItemsBox"></div>
        <div class="drawer-footer">
            <div class="subtotal-row">
                <span>Subtotal</span>
                <span id="cartSubtotal">$0.00</span>
            </div>
            <button class="btn btn-primary" style="width:100%;" id="checkoutBtn">
                <i class="fas fa-lock"></i> Secure Checkout
            </button>
        </div>
    </aside>

    <!-- ===== QUICK VIEW MODAL ===== -->
    <div class="modal-overlay" id="modalOverlay">
        <div class="modal-card" role="dialog" aria-modal="true">
            <button class="modal-close" id="modalClose"><i class="fas fa-times"></i></button>
            <img id="modalImg" src="" alt="Product preview">
            <div class="modal-info">
                <span class="category-tag" id="modalCat" style="font-size:11px;font-weight:700;color:var(--accent-hover);text-transform:uppercase;"></span>
                <h3 id="modalTitle" style="font-size:22px;font-weight:800;"></h3>
                <div id="modalRating" style="color:var(--warning);font-size:14px;"></div>
                <p id="modalDesc" style="color:var(--text-muted);font-size:14px;"></p>
                <div style="font-size:26px;font-weight:800;margin:6px 0 12px;" id="modalPrice"></div>
                <button class="btn btn-primary" id="modalAddBtn"><i class="fas fa-cart-plus"></i> Add to Cart</button>
            </div>
        </div>
    </div>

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

        /* ========== STATE ========== */
        let cart = [];
        let wishlist = new Set();
        let currentCategory = 'All';
        let currentSort = 'default';
        let quickViewProduct = null;

        /* ========== RENDER FUNCTIONS ========== */
        function renderCategories() {
            const grid = document.getElementById('categoriesGrid');
            grid.innerHTML = categories.map(c => `
                <div class="cat-card ${currentCategory === c.name ? 'active' : ''}" data-cat="${c.name}" tabindex="0">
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
            if (currentCategory !== 'All') {
                list = list.filter(p => p.category === currentCategory);
            }
            const q = document.getElementById('searchInput').value.trim().toLowerCase();
            if (q) {
                list = list.filter(p => p.name.toLowerCase().includes(q) || p.category.toLowerCase().includes(q));
            }
            if (currentSort === 'price-asc') list.sort((a, b) => a.price - b.price);
            if (currentSort === 'price-desc') list.sort((a, b) => b.price - a.price);
            if (currentSort === 'rating') list.sort((a, b) => b.rating - a.rating);
            return list;
        }

        function renderProducts() {
            const grid = document.getElementById('productsGrid');
            const list = getFilteredProducts();

            if (!list.length) {
                grid.innerHTML = `<p style="grid-column:1/-1;text-align:center;color:var(--text-muted);padding:48px 0;">No products match your filter.</p>`;
                return;
            }

            grid.innerHTML = list.map(p => `
                <article class="product-card">
                    <div class="img-wrap" onclick="openQuickView(${p.id})">
                        <img src="${p.img}" alt="${p.name}" loading="lazy">
                        ${p.badge ? `<span class="badge ${p.badge === 'Sale' ? 'sale' : ''}">${p.badge}</span>` : ''}
                        <button class="wish-btn ${wishlist.has(p.id) ? 'active' : ''}" data-wish="${p.id}" aria-label="Wishlist">
                            <i class="${wishlist.has(p.id) ? 'fas' : 'far'} fa-heart"></i>
                        </button>
                        <span class="quick-view-tag"><i class="fas fa-eye"></i> Quick View</span>
                    </div>
                    <div class="body">
                        <span class="category-tag">${p.category}</span>
                        <h5 onclick="openQuickView(${p.id})">${p.name}</h5>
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
                        <button class="add-btn" data-add="${p.id}">
                            <i class="fas fa-cart-plus"></i> Add to Cart
                        </button>
                    </div>
                </article>
            `).join('');

            grid.querySelectorAll('[data-add]').forEach(btn => {
                btn.addEventListener('click', () => {
                    const id = Number(btn.dataset.add);
                    addToCart(id, btn);
                });
            });

            grid.querySelectorAll('[data-wish]').forEach(btn => {
                btn.addEventListener('click', (e) => {
                    e.stopPropagation();
                    toggleWishlist(Number(btn.dataset.wish));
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

        /* ========== CART LOGIC ========== */
        function addToCart(id, btn = null) {
            const prod = products.find(p => p.id === id);
            if (!prod) return;

            const existing = cart.find(item => item.id === id);
            if (existing) {
                existing.qty++;
            } else {
                cart.push({ ...prod, qty: 1 });
            }

            updateCartUI();
            if (btn) {
                btn.classList.add('added');
                btn.innerHTML = '<i class="fas fa-check"></i> Added';
                setTimeout(() => {
                    btn.classList.remove('added');
                    btn.innerHTML = '<i class="fas fa-cart-plus"></i> Add to Cart';
                }, 1100);
            }
            showToast(`${prod.name} added to cart`);
        }

        function updateCartUI() {
            const totalQty = cart.reduce((sum, i) => sum + i.qty, 0);
            document.getElementById('cartCount').textContent = totalQty;
            document.getElementById('drawerCount').textContent = totalQty;

            const box = document.getElementById('cartItemsBox');
            if (!cart.length) {
                box.innerHTML = `<div class="empty-cart"><i class="fas fa-shopping-bag" style="font-size:36px;margin-bottom:10px;opacity:0.4;"></i><p>Your cart is empty.</p></div>`;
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
                            <span style="font-size:13px;font-weight:700;padding:0 4px;">${item.qty}</span>
                            <button class="qty-btn" onclick="changeQty(${item.id}, 1)">+</button>
                        </div>
                    </div>
                    <button class="remove-btn" onclick="removeFromCart(${item.id})" aria-label="Remove">
                        <i class="fas fa-trash-can"></i>
                    </button>
                </div>
            `).join('');

            const subtotal = cart.reduce((sum, i) => sum + i.price * i.qty, 0);
            document.getElementById('cartSubtotal').textContent = `$${subtotal.toFixed(2)}`;
        }

        window.changeQty = function(id, delta) {
            const item = cart.find(i => i.id === id);
            if (!item) return;
            item.qty += delta;
            if (item.qty <= 0) {
                cart = cart.filter(i => i.id !== id);
            }
            updateCartUI();
        };

        window.removeFromCart = function(id) {
            cart = cart.filter(i => i.id !== id);
            updateCartUI();
            showToast('Item removed from cart');
        };

        /* ========== WISHLIST ========== */
        function toggleWishlist(id) {
            if (wishlist.has(id)) {
                wishlist.delete(id);
                showToast('Removed from wishlist');
            } else {
                wishlist.add(id);
                showToast('Saved to wishlist');
            }
            document.getElementById('wishCount').textContent = wishlist.size;
            renderProducts();
        }

        /* ========== QUICK VIEW MODAL ========== */
        window.openQuickView = function(id) {
            const p = products.find(x => x.id === id);
            if (!p) return;
            quickViewProduct = p;

            document.getElementById('modalImg').src = p.img;
            document.getElementById('modalCat').textContent = p.category;
            document.getElementById('modalTitle').textContent = p.name;
            document.getElementById('modalRating').innerHTML = `<i class="fas fa-star"></i> ${p.rating} (${p.reviews} reviews)`;
            document.getElementById('modalDesc').textContent = p.desc;
            document.getElementById('modalPrice').innerHTML = `$${p.price} ${p.oldPrice ? `<span style="font-size:15px;color:var(--text-light);text-decoration:line-through;font-weight:500;">$${p.oldPrice}</span>` : ''}`;

            document.getElementById('modalOverlay').classList.add('open');
        };

        /* ========== DEAL TIMER ========== */
        function startDealTimer() {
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

        /* ========== TOAST ========== */
        function showToast(msg) {
            const toast = document.getElementById('toast');
            document.getElementById('toastMsg').textContent = msg;
            toast.classList.add('show');
            clearTimeout(window._toastTimer);
            window._toastTimer = setTimeout(() => toast.classList.remove('show'), 2200);
        }

        /* ========== INIT ========== */
        document.addEventListener('DOMContentLoaded', () => {
            document.getElementById('year').textContent = new Date().getFullYear();
            renderCategories();
            renderProducts();
            renderTestimonials();
            startDealTimer();
            updateCartUI();

            // Mobile menu
            document.getElementById('mobileToggle').addEventListener('click', () => {
                document.getElementById('mobileMenu').classList.toggle('open');
            });

            // Search
            document.getElementById('searchBtn').addEventListener('click', renderProducts);
            document.getElementById('searchInput').addEventListener('input', renderProducts);

            // Sort
            document.getElementById('sortSelect').addEventListener('change', (e) => {
                currentSort = e.target.value;
                renderProducts();
            });

            // Hero CTAs
            document.getElementById('shopNow').addEventListener('click', () => {
                document.getElementById('products').scrollIntoView({ behavior: 'smooth' });
            });
            document.getElementById('exploreDeals').addEventListener('click', () => {
                document.getElementById('deals').scrollIntoView({ behavior: 'smooth' });
            });

            // Deal Add
            document.getElementById('buyDeal').addEventListener('click', () => {
                // Add a temporary MacBook deal item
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

            // Cart Drawer
            document.getElementById('cartBtn').addEventListener('click', openDrawer);
            document.getElementById('closeDrawer').addEventListener('click', closeDrawer);
            document.getElementById('drawerOverlay').addEventListener('click', closeDrawer);

            function openDrawer() {
                document.getElementById('cartDrawer').classList.add('open');
                document.getElementById('drawerOverlay').classList.add('open');
            }
            function closeDrawer() {
                document.getElementById('cartDrawer').classList.remove('open');
                document.getElementById('drawerOverlay').classList.remove('open');
            }

            // Checkout demo
            document.getElementById('checkoutBtn').addEventListener('click', () => {
                if (!cart.length) {
                    showToast('Your cart is empty');
                    return;
                }
                showToast('Order placed successfully!');
                cart = [];
                updateCartUI();
                closeDrawer();
            });

            // Modal Close & Add
            document.getElementById('modalClose').addEventListener('click', () => {
                document.getElementById('modalOverlay').classList.remove('open');
            });
            document.getElementById('modalOverlay').addEventListener('click', (e) => {
                if (e.target.id === 'modalOverlay') {
                    document.getElementById('modalOverlay').classList.remove('open');
                }
            });
            document.getElementById('modalAddBtn').addEventListener('click', () => {
                if (quickViewProduct) addToCart(quickViewProduct.id);
                document.getElementById('modalOverlay').classList.remove('open');
            });

            // Theme Toggle
            document.getElementById('themeToggle').addEventListener('click', () => {
                const html = document.documentElement;
                const isDark = html.getAttribute('data-theme') === 'dark';
                html.setAttribute('data-theme', isDark ? 'light' : 'dark');
                document.querySelector('#themeToggle i').className = isDark ? 'fas fa-moon' : 'fas fa-sun';
            });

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
