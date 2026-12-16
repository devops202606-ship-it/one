<!-- ============================================================ -->
<!-- NexusShop - E-Commerce Web Application                       -->
<!-- UI Version: 4.0.1 (Aurora Commerce)                          -->
<!-- Build: 2026.12                                               -->
<!-- ============================================================ -->
<!doctype html>
<html lang="en" data-theme="light">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="app-version" content="4.0.1" />
    <title>NexusShop v4.0.1 — Next-Gen E-Commerce</title>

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

        /* ========== VERSION BADGE ========== */
        .version-badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: rgba(16, 185, 129, 0.16);
            border: 1px solid rgba(16, 185, 129, 0.35);
            color: #34d399;
            font-size: 10.5px;
            font-weight: 700;
            padding: 2px 8px;
            border-radius: 999px;
            letter-spacing: 0.3px;
            vertical-align: middle;
        }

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
        .cart-item-info p { font-size: 13px; color: var
