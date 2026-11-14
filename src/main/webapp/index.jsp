<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>NexusShop — Modern E‑Commerce</title>

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Syne:wght@700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

    <style>
        /* ========== ROOT VARIABLES ========== */
        :root {
            --bg: #f4f7f6;
            --bg-card: #ffffff;
            --primary: #0f172a;        /* Deep Slate */
            --primary-light: #1e293b;
            --accent: #10b981;         /* Vibrant Mint/Teal */
            --accent-light: #d1fae5;
            --accent-dark: #047857;
            --muted: #64748b;
            --muted-light: #94a3b8;
            --surface: #e2e8f0;
            --success: #10b981;
            --warning: #f59e0b;
            --radius: 12px;            /* Slightly sharper corners for tech feel */
            --radius-sm: 8px;
            --shadow: 0 4px 20px rgba(15, 23, 42, 0.05);
            --shadow-hover: 0 12px 32px rgba(16, 185, 129, 0.15);
            --transition: 0.3s ease;
            --container: 1240px;
        }

        /* ========== RESET & BASE ========== */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        html {
            scroll-behavior: smooth;
        }
        body {
            font-family: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
            background: var(--bg);
            color: var(--primary);
            line-height: 1.6;
            -webkit-font-smoothing: antialiased;
        }
        a {
            color: inherit;
            text-decoration: none;
        }
        img {
            display: block;
            max-width: 100%;
        }
        button {
            cursor: pointer;
            font-family: inherit;
            border: none;
            background: none;
            color: inherit;
        }
        input {
            font-family: inherit;
        }

        .container {
            width: 100%;
            max-width: var(--container);
            margin: 0 auto;
            padding: 0 24px;
        }

        /* ========== BUTTONS ========== */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 12px 28px;
            border-radius: var(--radius-sm);
            font-weight: 600;
            font-size: 15px;
            transition: var(--transition);
            border: 2px solid transparent;
        }
        .btn-primary {
            background: var(--accent);
            color: #fff;
            border-color: var(--accent);
        }
        .btn-primary:hover {
            background: var(--accent-dark);
            border-color: var(--accent-dark);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(16, 185, 129, 0.3);
        }
        .btn-secondary {
            background: var(--primary);
            color: #fff;
            border-color: var(--primary);
        }
        .btn-secondary:hover {
            background: var(--primary-light);
            transform: translateY(-2px);
        }
        .btn-ghost {
            background: rgba(255, 255, 255, 0.1);
            color: #fff;
            border-color: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(8px);
        }
        .btn-ghost:hover {
            background: rgba(255, 255, 255, 0.2);
            border-color: rgba(255, 255, 255, 0.4);
        }

        /* ========== HEADER ========== */
        header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: var(--primary); /* Dark header for contrast */
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }
        .header-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            padding: 16px 0;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            font-family: 'Syne', sans-serif;
            font-weight: 800;
            font-size: 24px;
            letter-spacing: -0.5px;
            color: #ffffff;
        }
        .brand .accent {
            color: var(--accent);
        }
        .brand i {
            font-size: 24px;
            color: var(--accent);
        }

        nav.main-nav ul {
            display: flex;
            gap: 8px;
            list-style: none;
            align-items: center;
        }
        nav.main-nav li a {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 8px 16px;
            border-radius: var(--radius-sm);
            font-weight: 500;
            font-size: 14px;
            color: var(--muted-light);
            transition: var(--transition);
        }
        nav.main-nav li a:hover,
        nav.main-nav li a.active {
            background: rgba(255,255,255,0.1);
            color: #fff;
        }

        .header-actions {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .header-actions .icon-btn {
            width: 40px;
            height: 40px;
            display: grid;
            place-items: center;
            border-radius: 50%;
            font-size: 18px;
            color: var(--muted-light);
            transition: var(--transition);
            position: relative;
        }
        .header-actions .icon-btn:hover {
            background: rgba(255,255,255,0.1);
            color: #fff;
        }

        .cart-count {
            position: absolute;
            top: 0;
            right: 0;
            background: var(--accent);
            color: #fff;
            font-size: 11px;
            font-weight: 700;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            display: grid;
            place-items: center;
            border: 2px solid var(--primary);
        }

        .search-wrap {
            display: flex;
            align-items: center;
            background: rgba(255,255,255,0.1);
            border-radius: var(--radius-sm);
            padding: 0 12px 0 16px;
            transition: var(--transition);
            border: 1px solid transparent;
        }
        .search-wrap:focus-within {
            border-color: var(--accent);
            background: rgba(255,255,255,0.15);
        }
        .search-wrap input {
            border: 0;
            background: transparent;
            outline: none;
            width: 100%;
            padding: 10px 0;
            font-size: 14px;
            color: #fff;
        }
        .search-wrap input::placeholder {
            color: var(--muted-light);
        }
        .search-wrap button {
            padding: 8px 0 8px 10px;
            color: var(--muted-light);
            transition: var(--transition);
        }
        .search-wrap button:hover {
            color: var(--accent);
        }

        .mobile-toggle {
            display: none;
            width: 40px;
            height: 40px;
            border-radius: var(--radius-sm);
            font-size: 20px;
            background: rgba(255,255,255,0.1);
            color: #fff;
        }

        #mobileMenu {
            display: none;
            background: var(--primary-light);
            padding: 12px 0 20px;
        }
        #mobileMenu ul {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        #mobileMenu ul li a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            border-radius: var(--radius-sm);
            font-weight: 500;
            color: var(--muted-light);
        }
        #mobileMenu ul li a:hover {
            background: rgba(255,255,255,0.05);
            color: #fff;
        }
        #mobileMenu ul li a i {
            width: 22px;
            color: var(--accent);
        }

        /* ========== HERO ========== */
        .hero {
            position: relative;
            display: flex;
            align-items: center;
            min-height: 520px;
            border-radius: var(--radius);
            overflow: hidden;
            margin: 24px 24px 0;
            background: var(--primary);
        }
        .hero::before {
            content: '';
            position: absolute;
            inset: 0;
            background: url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1400&q=80') center/cover no-repeat;
            opacity: 0.4;
            z-index: 0;
            mix-blend-mode: overlay;
        }
        .hero::after {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(90deg, var(--primary) 0%, rgba(15,23,42,0.6) 100%);
            z-index: 0;
        }
        .hero .container {
            position: relative;
            z-index: 1;
        }
        .hero .badge {
            display: inline-block;
            background: rgba(16, 185, 129, 0.15);
            color: var(--accent);
            border: 1px solid rgba(16, 185, 129, 0.3);
            padding: 6px 16px;
            border-radius: 999px;
            font-weight: 600;
            font-size: 13px;
            letter-spacing: 0.5px;
            margin-bottom: 20px;
        }
        .hero h1 {
            font-family: 'Syne', sans-serif;
            font-size: 56px;
            font-weight: 800;
            color: #fff;
            line-height: 1.1;
            max-width: 640px;
            margin-bottom: 20px;
        }
        .hero p {
            color: var(--muted-light);
            font-size: 18px;
            max-width: 520px;
            margin-bottom: 32px;
        }
        .hero .actions {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
        }

        /* ========== SECTION ========== */
        .section {
            padding: 64px 0;
        }
        .section-header {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 40px;
            flex-wrap: wrap;
        }
        .section-header .title-group h2 {
            font-family: 'Syne', sans-serif;
            font-size: 32px;
            font-weight: 800;
            color: var(--primary);
        }
        .section-header .title-group p {
            color: var(--muted);
            margin-top: 6px;
            font-size: 15px;
        }
        .section-header .view-all {
            font-weight: 600;
            color: var(--accent-dark);
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            transition: var(--transition);
        }
        .section-header .view-all:hover {
            gap: 12px;
            color: var(--accent);
        }

        /* ========== CATEGORIES ========== */
        .categories-grid {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 20px;
        }
        .cat-card {
            background: var(--bg-card);
            border-radius: var(--radius);
            padding: 28px 20px;
            text-align: center;
            box-shadow: var(--shadow);
            transition: var(--transition);
            cursor: pointer;
            border: 1px solid var(--surface);
        }
        .cat-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-hover);
            border-color: var(--accent-light);
        }
        .cat-card .icon-wrap {
            width: 60px;
            height: 60px;
            border-radius: var(--radius-sm);
            background: var(--bg);
            display: grid;
            place-items: center;
            margin: 0 auto 16px;
            font-size: 24px;
            color: var(--primary);
            transition: var(--transition);
        }
        .cat-card:hover .icon-wrap {
            background: var(--accent);
            color: #fff;
        }
        .cat-card h4 {
            font-size: 15px;
            font-weight: 700;
        }
        .cat-card .count {
            font-size: 13px;
            color: var(--muted);
            margin-top: 4px;
        }

        /* ========== PRODUCTS ========== */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
        }
        .product-card {
            background: var(--bg-card);
            border-radius: var(--radius);
            overflow: hidden;
            box-shadow: var(--shadow);
            transition: var(--transition);
            display: flex;
            flex-direction: column;
            border: 1px solid var(--surface);
        }
        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: var(--shadow-hover);
            border-color: var(--accent-light);
        }
        .product-card .img-wrap {
            position: relative;
            overflow: hidden;
            background: var(--bg);
            aspect-ratio: 1 / 1;
        }
        .product-card .img-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .product-card:hover .img-wrap img {
            transform: scale(1.08);
        }
        .product-card .badge {
            position: absolute;
            top: 16px;
            left: 16px;
            background: var(--primary);
            color: #fff;
            padding: 6px 14px;
            border-radius: var(--radius-sm);
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }
        .product-card .badge.sale {
            background: var(--accent);
        }
        .product-card .wish-btn {
            position: absolute;
            top: 16px;
            right: 16px;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #fff;
            display: grid;
            place-items: center;
            font-size: 16px;
            color: var(--muted);
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            transition: var(--transition);
        }
        .product-card .wish-btn:hover {
            color: var(--accent);
            transform: scale(1.1);
        }
        .product-card .body {
            padding: 20px 20px 16px;
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        .product-card .body .category-tag {
            font-size: 12px;
            color: var(--accent-dark);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 700;
        }
        .product-card .body h5 {
            font-size: 16px;
            font-weight: 700;
            line-height: 1.4;
        }
        .product-card .body .price-row {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: auto;
        }
        .product-card .body .price {
            font-weight: 800;
            font-size: 20px;
            color: var(--primary);
        }
        .product-card .body .old-price {
            color: var(--muted-light);
            text-decoration: line-through;
            font-size: 14px;
        }
        .product-card .body .rating {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 14px;
            color: var(--warning);
        }
        .product-card .body .rating span {
            color: var(--muted);
            font-weight: 500;
            font-size: 13px;
        }
        .product-card .footer {
            padding: 0 20px 20px;
        }
        .product-card .footer .add-btn {
            width: 100%;
            padding: 12px;
            border-radius: var(--radius-sm);
            background: var(--bg);
            color: var(--primary);
            font-weight: 700;
            font-size: 14px;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            border: 1px solid var(--surface);
        }
        .product-card .footer .add-btn:hover {
            background: var(--primary);
            color: #fff;
            border-color: var(--primary);
        }
        .product-card .footer .add-btn.added {
            background: var(--success);
            color: #fff;
            border-color: var(--success);
        }

        /* ========== DEAL ========== */
        .deal-wrap {
            display: flex;
            gap: 0;
            background: var(--bg-card);
            border-radius: var(--radius);
            overflow: hidden;
            box-shadow: var(--shadow);
            border: 1px solid var(--surface);
        }
        .deal-wrap .deal-img {
            flex: 0 0 50%;
            background: var(--bg);
        }
        .deal-wrap .deal-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .deal-wrap .deal-content {
            flex: 1;
            padding: 48px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .deal-wrap .deal-content .tag {
            display: inline-block;
            background: rgba(245, 158, 11, 0.15);
            color: var(--warning);
            padding: 6px 14px;
            border-radius: var(--radius-sm);
            font-size: 13px;
            font-weight: 700;
            align-self: flex-start;
            margin-bottom: 16px;
        }
        .deal-wrap .deal-content h3 {
            font-family: 'Syne', sans-serif;
            font-size: 32px;
            font-weight: 800;
            margin-bottom: 8px;
        }
        .deal-wrap .deal-content .desc {
            color: var(--muted);
            margin-bottom: 24px;
            font-size: 16px;
        }
        .deal-wrap .deal-content .price-big {
            font-size: 36px;
            font-weight: 800;
            color: var(--primary);
        }
        .deal-wrap .deal-content .price-big .old {
            font-size: 22px;
            font-weight: 500;
            color: var(--muted-light);
            text-decoration: line-through;
            margin-left: 12px;
        }
        .deal-wrap .deal-content .stock {
            font-size: 15px;
            color: var(--muted);
            margin: 8px 0 24px;
        }
        .deal-wrap .deal-content .stock strong {
            color: var(--accent-dark);
        }

        .timer-grid {
            display: flex;
            gap: 16px;
            margin-bottom: 32px;
        }
        .timer-box {
            background: var(--bg);
            padding: 12px 20px;
            border-radius: var(--radius-sm);
            min-width: 80px;
            text-align: center;
            border: 1px solid var(--surface);
        }
        .timer-box .num {
            font-size: 28px;
            font-weight: 800;
            color: var(--primary);
            line-height: 1.2;
        }
        .timer-box .label {
            font-size: 12px;
            color: var(--muted);
            font-weight: 600;
        }

        /* ========== TESTIMONIALS ========== */
        .testimonials-scroll {
            display: flex;
            gap: 24px;
            overflow-x: auto;
            padding-bottom: 24px;
            scroll-snap-type: x mandatory;
        }
        .testimonials-scroll::-webkit-scrollbar {
            height: 6px;
        }
        .testimonials-scroll::-webkit-scrollbar-thumb {
            background: var(--surface);
            border-radius: 999px;
        }
        .testimonial-card {
            flex: 0 0 360px;
            background: var(--bg-card);
            border-radius: var(--radius);
            padding: 32px;
            box-shadow: var(--shadow);
            scroll-snap-align: start;
            border: 1px solid var(--surface);
        }
        .testimonial-card .stars {
            color: var(--warning);
            font-size: 18px;
            margin-bottom: 16px;
        }
        .testimonial-card blockquote {
            font-size: 16px;
            line-height: 1.6;
            color: var(--primary);
            margin-bottom: 24px;
            font-weight: 500;
        }
        .testimonial-card .author {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .testimonial-card .author .avatar {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            object-fit: cover;
        }
        .testimonial-card .author .name {
            font-weight: 700;
            font-size: 15px;
        }
        .testimonial-card .author .role {
            font-size: 13px;
            color: var(--muted);
        }

        /* ========== NEWSLETTER ========== */
        .newsletter-wrap {
            background: var(--primary);
            border-radius: var(--radius);
            padding: 56px 64px;
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 40px;
            flex-wrap: wrap;
            position: relative;
            overflow: hidden;
        }
        .newsletter-wrap::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -10%;
            width: 400px;
            height: 400px;
            background: var(--accent);
            filter: blur(150px);
            opacity: 0.2;
            border-radius: 50%;
        }
        .newsletter-wrap .text {
            position: relative;
            z-index: 1;
        }
        .newsletter-wrap .text h3 {
            font-family: 'Syne', sans-serif;
            font-size: 32px;
            font-weight: 800;
            margin-bottom: 8px;
        }
        .newsletter-wrap .text p {
            color: var(--muted-light);
            font-size: 16px;
        }
        .newsletter-wrap form {
            display: flex;
            gap: 12px;
            flex: 1;
            max-width: 480px;
            position: relative;
            z-index: 1;
        }
        .newsletter-wrap form input {
            flex: 1;
            padding: 16px 24px;
            border-radius: var(--radius-sm);
            border: 1px solid rgba(255,255,255,0.2);
            font-size: 15px;
            background: rgba(255, 255, 255, 0.05);
            color: #fff;
            transition: var(--transition);
        }
        .newsletter-wrap form input::placeholder {
            color: var(--muted-light);
        }
        .newsletter-wrap form input:focus {
            outline: none;
            border-color: var(--accent);
            background: rgba(255, 255, 255, 0.1);
        }
        .newsletter-wrap form .btn {
            padding: 16px 32px;
        }
        #newsletterMsg {
            position: absolute;
            bottom: -30px;
            left: 0;
            font-size: 14px;
            font-weight: 500;
        }

        /* ========== FOOTER ========== */
        footer {
            padding: 64px 0 32px;
            background: var(--bg-card);
            border-top: 1px solid var(--surface);
            margin-top: 64px;
        }
        .footer-grid {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr;
            gap: 48px;
            margin-bottom: 48px;
        }
        .footer-grid .brand-col .brand {
            color: var(--primary);
            font-size: 24px;
            margin-bottom: 16px;
        }
        .footer-grid .brand-col p {
            color: var(--muted);
            font-size: 15px;
            max-width: 300px;
            line-height: 1.6;
        }
        .footer-grid .brand-col .socials {
            display: flex;
            gap: 12px;
            margin-top: 24px;
        }
        .footer-grid .brand-col .socials a {
            width: 40px;
            height: 40px;
            border-radius: var(--radius-sm);
            background: var(--bg);
            display: grid;
            place-items: center;
            color: var(--muted);
            transition: var(--transition);
        }
        .footer-grid .brand-col .socials a:hover {
            background: var(--accent);
            color: #fff;
        }
        .footer-grid .col h5 {
            font-weight: 700;
            font-size: 16px;
            margin-bottom: 20px;
            color: var(--primary);
        }
        .footer-grid .col ul {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 12px;
        }
        .footer-grid .col ul li a {
            color: var(--muted);
            font-size: 15px;
            transition: var(--transition);
        }
        .footer-grid .col ul li a:hover {
            color: var(--accent-dark);
        }
        .footer-bottom {
            text-align: center;
            padding-top: 32px;
            border-top: 1px solid var(--surface);
            color: var(--muted);
            font-size: 14px;
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 1200px) {
            .products-grid { grid-template-columns: repeat(3, 1fr); }
            .categories-grid { grid-template-columns: repeat(3, 1fr); }
            .footer-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 992px) {
            .hero h1 { font-size: 42px; }
            .hero { min-height: 400px; margin: 16px 16px 0; }
            .deal-wrap { flex-direction: column; }
            .deal-wrap .deal-img { flex: 0 0 300px; }
            .deal-wrap .deal-content { padding: 32px; }
            .newsletter-wrap { padding: 40px; flex-direction: column; text-align: center; }
            .newsletter-wrap form { max-width: 100%; justify-content: center; }
            #newsletterMsg { position: static; margin-top: 12px; display: block; }
        }
        @media (max-width: 768px) {
            nav.main-nav { display: none; }
            .mobile-toggle { display: grid; place-items: center; }
            .products-grid { grid-template-columns: repeat(2, 1fr); gap: 16px; }
            .categories-grid { grid-template-columns: repeat(2, 1fr); }
            .hero h1 { font-size: 32px; }
            .header-inner { flex-wrap: nowrap; }
            .search-wrap { display: none; } /* Hide search on mobile to save space */
            .footer-grid { grid-template-columns: 1fr; gap: 32px; }
            .newsletter-wrap form { flex-direction: column; }
            .newsletter-wrap form .btn { width: 100%; }
            .deal-wrap .deal-content h3 { font-size: 24px; }
            .deal-wrap .deal-content .price-big { font-size: 28px; }
        }
        @media (max-width: 480px) {
            .products-grid { grid-template-columns: 1fr; }
            .categories-grid { grid-template-columns: repeat(2, 1fr); gap: 12px; }
            .hero { margin: 0; border-radius: 0; padding: 48px 0; }
            .hero h1 { font-size: 28px; }
            .container { padding: 0 16px; }
            .timer-box { min-width: 60px; padding: 8px 12px; }
            .timer-box .num { font-size: 20px; }
            .section-header .title-group h2 { font-size: 24px; }
        }
    </style>
</head>

<body>

    <!-- ===== HEADER ===== -->
    <header>
        <div class="container header-inner">
            <div style="display:flex;align-items:center;gap:12px;">
                <button class="mobile-toggle" id="mobileToggle" aria-label="Toggle menu">
                    <i class="fas fa-bars"></i>
                </button>
                <a class="brand" href="#">
                    <i class="fas fa-cube"></i>
                    <span>Nexus<span class="accent">Shop</span></span>
                </a>
            </div>

            <nav class="main-nav" id="mainNav" aria-label="Main navigation">
                <ul>
                    <li><a href="#" class="active"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="#categories"><i class="fas fa-th-large"></i> Categories</a></li>
                    <li><a href="#products"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
                    <li><a href="#testimonials"><i class="fas fa-star"></i> Reviews</a></li>
                </ul>
            </nav>

            <div style="display:flex;align-items:center;gap:16px;">
                <div class="search-wrap" role="search">
                    <input type="search" id="searchInput" placeholder="Search products..." aria-label="Search" />
                    <button id="searchBtn" aria-label="Submit search"><i class="fas fa-search"></i></button>
                </div>

                <div class="header-actions">
                    <button class="icon-btn" title="Account" aria-label="Account"><i class="far fa-user"></i></button>
                    <button class="icon-btn" title="Wishlist" aria-label="Wishlist"><i class="far fa-heart"></i></button>
                    <div class="cart-wrap" style="position:relative;">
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
                    <div class="
