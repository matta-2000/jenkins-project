<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
  <title>NovaMart · premium retail</title>
  <!-- Google Fonts & Icons -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    :root {
      --bg-body: #f6f9fc;
      --bg-surface: #ffffff;
      --bg-soft: #f1f5f9;
      --text-primary: #0b1121;
      --text-secondary: #334155;
      --border-light: #e2e8f0;
      --accent-blue: #2563eb;
      --accent-indigo: #4f46e5;
      --gradient-brand: linear-gradient(145deg, #2563eb, #7c3aed);
      --shadow-card: 0 20px 40px -12px rgba(0, 0, 0, 0.08), 0 2px 6px rgba(0,0,0,0.02);
      --shadow-glow: 0 20px 30px -10px rgba(37, 99, 235, 0.15);
      --radius-xl: 32px;
      --radius-lg: 24px;
      --radius-md: 16px;
      --radius-sm: 12px;
      --transition: all 0.3s cubic-bezier(0.2, 0, 0, 1);
    }

    body.dark {
      --bg-body: #0b1120;
      --bg-surface: #141d2b;
      --bg-soft: #1e293b;
      --text-primary: #f1f5f9;
      --text-secondary: #b7c4d9;
      --border-light: #283548;
      --shadow-card: 0 20px 40px -12px rgba(0,0,0,0.6);
      --shadow-glow: 0 20px 30px -10px rgba(37, 99, 235, 0.25);
    }

    body {
      font-family: 'Inter', sans-serif;
      background: var(--bg-body);
      color: var(--text-primary);
      transition: background 0.2s, color 0.2s;
      line-height: 1.5;
    }

    .container {
      max-width: 1260px;
      margin: 0 auto;
      padding: 0 28px;
    }

    /* glassmorphism header */
    .glass-header {
      position: sticky;
      top: 0;
      z-index: 60;
      backdrop-filter: blur(16px) saturate(160%);
      -webkit-backdrop-filter: blur(16px) saturate(160%);
      background: rgba(255,255,255,0.62);
      border-bottom: 1px solid rgba(255,255,255,0.35);
      transition: background 0.2s;
    }
    body.dark .glass-header {
      background: rgba(11, 17, 32, 0.78);
      border-bottom: 1px solid rgba(255,255,255,0.04);
    }

    .header-flex {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
      padding: 14px 0;
      flex-wrap: wrap;
    }

    .logo {
      font-size: 26px;
      font-weight: 800;
      letter-spacing: -0.02em;
      background: var(--gradient-brand);
      -webkit-background-clip: text;
      background-clip: text;
      color: transparent;
      display: flex;
      align-items: center;
      gap: 6px;
    }
    .logo i {
      color: #fff;
      background: var(--gradient-brand);
      padding: 6px 8px;
      border-radius: 60px;
      font-size: 18px;
    }

    .nav-links {
      display: flex;
      gap: 28px;
      font-weight: 600;
    }
    .nav-link {
      color: var(--text-secondary);
      transition: var(--transition);
      font-size: 0.95rem;
      position: relative;
    }
    .nav-link::after {
      content: '';
      position: absolute;
      left: 0;
      bottom: -4px;
      width: 0;
      height: 2.5px;
      background: var(--accent-blue);
      transition: 0.25s;
      border-radius: 8px;
    }
    .nav-link:hover { color: var(--text-primary); }
    .nav-link:hover::after { width: 100%; }
    .nav-link.active { color: var(--accent-blue); font-weight: 700; }

    .search-bar {
      background: var(--bg-surface);
      border-radius: 60px;
      padding: 8px 18px 8px 22px;
      display: flex;
      align-items: center;
      gap: 12px;
      border: 1px solid var(--border-light);
      transition: var(--transition);
      box-shadow: 0 2px 6px rgba(0,0,0,0.01);
      flex: 0 1 260px;
    }
    .search-bar:focus-within {
      border-color: var(--accent-blue);
      box-shadow: 0 0 0 3px rgba(37,99,235,0.15);
    }
    .search-bar input {
      background: transparent;
      border: none;
      outline: none;
      font-size: 0.9rem;
      width: 100%;
      color: var(--text-primary);
    }
    .search-bar i { color: var(--text-secondary); }

    .action-icons {
      display: flex;
      gap: 10px;
      align-items: center;
    }
    .icon-circle {
      background: var(--bg-surface);
      width: 42px;
      height: 42px;
      border-radius: 60px;
      display: flex;
      align-items: center;
      justify-content: center;
      border: 1px solid var(--border-light);
      transition: var(--transition);
      color: var(--text-primary);
      font-size: 1rem;
      cursor: pointer;
    }
    .icon-circle:hover {
      background: var(--accent-blue);
      color: white;
      transform: translateY(-3px);
      box-shadow: var(--shadow-glow);
      border-color: var(--accent-blue);
    }
    .cart-badge {
      position: relative;
    }
    .cart-count-badge {
      position: absolute;
      top: -5px;
      right: -5px;
      background: var(--gradient-brand);
      color: white;
      font-size: 11px;
      font-weight: 700;
      width: 20px;
      height: 20px;
      border-radius: 40px;
      display: flex;
      align-items: center;
      justify-content: center;
      box-shadow: 0 4px 8px rgba(37,99,235,0.3);
    }

    /* hero — refined */
    .hero-modern {
      background: var(--gradient-brand);
      border-radius: 0 0 56px 56px;
      padding: 72px 0 64px;
      margin-bottom: 48px;
      position: relative;
      overflow: hidden;
      box-shadow: 0 16px 40px -12px rgba(37,99,235,0.25);
    }
    .hero-modern::before {
      content: '';
      position: absolute;
      inset: 0;
      background: radial-gradient(circle at 30% 20%, rgba(255,255,255,0.12), transparent 70%);
    }
    .hero-content {
      position: relative;
      z-index: 2;
      text-align: center;
      color: white;
    }
    .hero-badge {
      background: rgba(255,255,255,0.15);
      backdrop-filter: blur(6px);
      padding: 6px 20px;
      border-radius: 40px;
      display: inline-block;
      font-weight: 600;
      font-size: 0.8rem;
      letter-spacing: 0.4px;
      margin-bottom: 20px;
      border: 1px solid rgba(255,255,255,0.1);
    }
    .hero-content h1 {
      font-size: 54px;
      font-weight: 800;
      letter-spacing: -0.02em;
      line-height: 1.1;
      max-width: 680px;
      margin: 0 auto;
    }
    .hero-content h1 span { 
      background: linear-gradient(to right, #fbbf24, #fcd34d);
      -webkit-background-clip: text;
      background-clip: text;
      color: transparent;
    }
    .hero-actions {
      display: flex;
      gap: 14px;
      justify-content: center;
      margin-top: 32px;
      flex-wrap: wrap;
    }
    .btn-primary {
      background: white;
      color: #0b1121;
      border: none;
      padding: 14px 36px;
      border-radius: 60px;
      font-weight: 700;
      font-size: 1rem;
      transition: var(--transition);
      box-shadow: 0 6px 18px rgba(0,0,0,0.08);
      cursor: pointer;
    }
    .btn-primary:hover { transform: scale(1.02); box-shadow: 0 12px 30px rgba(0,0,0,0.12); }
    .btn-outline-light {
      background: transparent;
      border: 1.5px solid rgba(255,255,255,0.5);
      color: white;
      padding: 14px 36px;
      border-radius: 60px;
      font-weight: 600;
      transition: var(--transition);
      cursor: pointer;
      backdrop-filter: blur(4px);
    }
    .btn-outline-light:hover { background: rgba(255,255,255,0.08); border-color: white; }

    .section-header {
      text-align: center;
      margin-bottom: 40px;
    }
    .section-header h2 {
      font-size: 32px;
      font-weight: 800;
      letter-spacing: -0.01em;
    }
    .section-header p {
      color: var(--text-secondary);
      margin-top: 6px;
    }

    /* category cards */
    .category-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
      gap: 24px;
      margin-bottom: 60px;
    }
    .category-card {
      background: var(--bg-surface);
      border-radius: var(--radius-lg);
      padding: 24px 12px;
      text-align: center;
      border: 1px solid var(--border-light);
      transition: var(--transition);
      cursor: default;
      box-shadow: var(--shadow-card);
    }
    .category-card:hover {
      transform: translateY(-6px);
      border-color: var(--accent-blue);
      box-shadow: var(--shadow-glow);
    }
    .category-icon {
      font-size: 34px;
      background: var(--gradient-brand);
      -webkit-background-clip: text;
      background-clip: text;
      color: transparent;
      margin-bottom: 12px;
    }
    .category-card h4 { font-weight: 700; }

    /* product grid premium */
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(270px, 1fr));
      gap: 32px;
      margin-bottom: 56px;
    }
    .product-card {
      background: var(--bg-surface);
      border-radius: var(--radius-lg);
      overflow: hidden;
      border: 1px solid var(--border-light);
      transition: var(--transition);
      box-shadow: var(--shadow-card);
    }
    .product-card:hover {
      transform: translateY(-8px);
      box-shadow: var(--shadow-glow);
    }
    .product-img {
      width: 100%;
      height: 240px;
      object-fit: cover;
      display: block;
      transition: transform 0.4s ease;
    }
    .product-card:hover .product-img { transform: scale(1.02); }
    .product-info {
      padding: 20px 20px 24px;
    }
    .product-title {
      font-weight: 700;
      font-size: 1.1rem;
    }
    .price-row {
      display: flex;
      align-items: baseline;
      gap: 8px;
      margin: 8px 0 6px;
    }
    .price-tag {
      font-weight: 800;
      font-size: 1.4rem;
      color: var(--accent-blue);
    }
    .old-price-tag {
      font-size: 0.9rem;
      text-decoration: line-through;
      color: var(--text-secondary);
    }
    .rating-stars {
      color: #fbbf24;
      font-size: 0.9rem;
    }
    .product-actions {
      display: flex;
      gap: 12px;
      margin-top: 16px;
    }
    .btn-add {
      flex: 1;
      background: var(--bg-soft);
      border: 1px solid var(--border-light);
      padding: 12px 8px;
      border-radius: 60px;
      font-weight: 600;
      transition: var(--transition);
      cursor: pointer;
      color: var(--text-primary);
      font-size: 0.9rem;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }
    .btn-add:hover {
      background: var(--accent-blue);
      color: white;
      border-color: var(--accent-blue);
    }
    .btn-wishlist {
      width: 48px;
      border-radius: 60px;
      background: var(--bg-soft);
      border: 1px solid var(--border-light);
      transition: var(--transition);
      cursor: pointer;
      color: var(--text-secondary);
    }
    .btn-wishlist:hover { background: #fee2e2; color: #dc2626; }

    /* flash sale premium */
    .flash-sale {
      background: var(--bg-surface);
      border-radius: var(--radius-xl);
      padding: 32px 40px;
      margin: 48px 0;
      border: 1px solid var(--border-light);
      box-shadow: var(--shadow-card);
      display: flex;
      flex-wrap: wrap;
      gap: 40px;
      align-items: center;
    }
    .sale-image {
      flex: 1 1 280px;
      border-radius: var(--radius-md);
      overflow: hidden;
      max-height: 280px;
    }
    .sale-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
    .sale-content {
      flex: 2 1 320px;
    }
    .sale-content h2 {
      font-size: 34px;
      font-weight: 800;
    }
    .timer-group {
      display: flex;
      gap: 16px;
      margin: 20px 0;
      flex-wrap: wrap;
    }
    .time-card {
      background: var(--bg-soft);
      padding: 10px 16px;
      border-radius: var(--radius-sm);
      text-align: center;
      min-width: 68px;
    }
    .time-number {
      font-size: 30px;
      font-weight: 800;
      color: var(--accent-blue);
      letter-spacing: -0.02em;
    }
    .time-card span { font-size: 0.75rem; color: var(--text-secondary); }

    .flash-price {
      font-size: 32px;
      font-weight: 800;
      color: var(--accent-blue);
      margin: 12px 0;
    }
    .flash-price .old {
      font-size: 1.1rem;
      text-decoration: line-through;
      color: var(--text-secondary);
      margin-left: 12px;
      font-weight: 500;
    }

    /* testimonial scroll */
    .testimonial-scroll {
      display: flex;
      gap: 28px;
      overflow-x: auto;
      padding: 12px 4px 24px;
      scrollbar-width: thin;
      scrollbar-color: var(--accent-blue) transparent;
    }
    .testimonial-card {
      min-width: 300px;
      background: var(--bg-surface);
      border-radius: var(--radius-lg);
      padding: 24px 28px;
      border: 1px solid var(--border-light);
      box-shadow: var(--shadow-card);
    }

    /* newsletter premium */
    .newsletter-modern {
      background: var(--gradient-brand);
      border-radius: var(--radius-xl);
      padding: 48px 32px;
      text-align: center;
      color: white;
      margin: 32px 0 16px;
    }
    .newsletter-modern h3 { font-size: 30px; font-weight: 700; }
    .newsletter-modern p { opacity: 0.85; margin-top: 6px; }
    .newsletter-form {
      display: flex;
      justify-content: center;
      gap: 14px;
      flex-wrap: wrap;
      margin-top: 24px;
    }
    .newsletter-form input {
      padding: 14px 26px;
      border-radius: 60px;
      border: none;
      width: 300px;
      background: rgba(255,255,255,0.95);
      font-size: 1rem;
      color: #0b1121;
    }
    .newsletter-form .btn-primary {
      background: #0b1121;
      color: white;
      padding: 14px 32px;
    }
    .newsletter-form .btn-primary:hover { background: #1e293b; }

    /* footer */
    .footer-modern {
      margin-top: 48px;
      padding: 40px 0 24px;
      border-top: 1px solid var(--border-light);
    }

    /* responsive */
    @media (max-width: 880px) {
      .nav-links { display: none; }
      .search-bar { flex: 1; min-width: 140px; }
      .hero-content h1 { font-size: 38px; }
    }
    @media (max-width: 640px) {
      .container { padding: 0 18px; }
      .category-grid { grid-template-columns: repeat(2,1fr); }
      .product-grid { grid-template-columns: 1fr; }
      .flash-sale { flex-direction: column; text-align: center; padding: 24px; }
      .timer-group { justify-content: center; }
      .sale-image { max-height: 200px; }
    }
    button { background: none; border: none; cursor: pointer; }
    .theme-toggle i { transition: 0.2s; }
  </style>
</head>
<body>

<header class="glass-header">
  <div class="container header-flex">
    <div class="logo"><i class="fas fa-bolt"></i> NovaMart</div>
    <div class="nav-links">
      <a href="#" class="nav-link active">Home</a>
      <a href="#" class="nav-link">Shop</a>
      <a href="#" class="nav-link">Deals</a>
      <a href="#" class="nav-link">Insights</a>
    </div>
    <div class="search-bar">
      <i class="fas fa-search"></i>
      <input type="text" id="globalSearch" placeholder="Search ..." />
    </div>
    <div class="action-icons">
      <div class="icon-circle theme-toggle" id="themeToggle"><i class="fas fa-moon"></i></div>
      <div class="icon-circle"><i class="far fa-heart"></i></div>
      <div class="icon-circle cart-badge" id="cartIconBtn">
        <i class="fas fa-bag-shopping"></i>
        <span class="cart-count-badge" id="cartCountDisplay">0</span>
      </div>
    </div>
  </div>
</header>

<main>
  <!-- hero -->
  <section class="hero-modern">
    <div class="container hero-content">
      <div class="hero-badge"><i class="fas fa-gem"></i> exclusive drop · 2026</div>
      <h1>Step into <span>the future</span> of style</h1>
      <p style="font-size:1.1rem; max-width:540px; margin:16px auto; opacity:0.9;">Curated design, premium materials, and lightning deals — redefined.</p>
      <div class="hero-actions">
        <button class="btn-primary" id="shopNowHero"><i class="fas fa-arrow-right" style="margin-right:8px;"></i>Shop now</button>
        <button class="btn-outline-light" id="exploreDealsHero">Explore deals</button>
      </div>
    </div>
  </section>

  <div class="container">
    <!-- categories -->
    <div class="section-header">
      <h2>Browse collections</h2>
      <p>find your vibe</p>
    </div>
    <div class="category-grid" id="categoryGrid"></div>

    <!-- products -->
    <div class="section-header" id="productsSection">
      <h2>✨ trending now</h2>
      <p>most loved by the community</p>
    </div>
    <div class="product-grid" id="productGrid"></div>

    <!-- flash sale -->
    <div id="dealsSection">
      <div class="flash-sale">
        <div class="sale-image">
          <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=800&q=80" alt="MacBook Pro" />
        </div>
        <div class="sale-content">
          <h2>⚡ flash sale</h2>
          <p style="color:var(--text-secondary);">MacBook Pro M3 · up to 20% off + bundle</p>
          <div class="timer-group" id="countdownTimer">
            <div class="time-card"><div class="time-number" id="days">00</div><span>days</span></div>
            <div class="time-card"><div class="time-number" id="hours">00</div><span>hrs</span></div>
            <div class="time-card"><div class="time-number" id="minutes">00</div><span>min</span></div>
            <div class="time-card"><div class="time-number" id="seconds">00</div><span>sec</span></div>
          </div>
          <div class="flash-price">$1,299 <span class="old">$1,699</span></div>
          <button class="btn-primary" id="flashDealBtn" style="background:var(--accent-blue);color:white;">Grab deal <i class="fas fa-arrow-right"></i></button>
        </div>
      </div>
    </div>

    <!-- testimonials -->
    <div class="section-header">
      <h2>❤️ customer love</h2>
      <p>real stories from real shoppers</p>
    </div>
    <div class="testimonial-scroll" id="testimonialList"></div>

    <!-- newsletter -->
    <div class="newsletter-modern">
      <h3>join the inner circle</h3>
      <p>early access, exclusive rewards & first dibs on drops</p>
      <form id="newsletterFormModern" class="newsletter-form">
        <input type="email" id="newsEmail" placeholder="you@example.com" required />
        <button type="submit" class="btn-primary">Subscribe →</button>
      </form>
      <div id="newsletterMsgModern" style="margin-top:16px; font-size:0.95rem; font-weight:500;"></div>
    </div>
  </div>
</main>

<footer class="footer-modern">
  <div class="container" style="display:flex; justify-content:space-between; flex-wrap:wrap; gap:32px;">
    <div><div class="logo" style="font-size:24px;">NovaMart</div><p style="margin-top:10px; max-width:240px; color:var(--text-secondary);">next‑gen e‑commerce · innovation meets style</p></div>
    <div><h4 style="font-weight:700;">Explore</h4><p style="color:var(--text-secondary);">About<br/>Careers<br/>Sustainability</p></div>
    <div><h4 style="font-weight:700;">Support</h4><p style="color:var(--text-secondary);">Help Center<br/>Returns<br/>Contact</p></div>
  </div>
  <div class="container" style="text-align:center; margin-top:40px; padding-top:20px; border-top:1px solid var(--border-light); color:var(--text-secondary); font-size:0.9rem;">© 2026 NovaMart — redefining modern retail</div>
</footer>

<script>
  // ————————————————————————————————————————————
  // DATA
  // ————————————————————————————————————————————
  const CATEGORIES = [
    { id: 'audio', name: 'Audio & Hi‑Fi', icon: 'fa-headphones' },
    { id: 'wearables', name: 'Wearables', icon: 'fa-apple-alt' },
    { id: 'gaming', name: 'Gaming Gear', icon: 'fa-gamepad' },
    { id: 'fashion', name: 'Streetwear', icon: 'fa-vest' },
    { id: 'accessories', name: 'Luxury Acc.', icon: 'fa-gem' },
    { id: 'smart-home', name: 'Smart Home', icon: 'fa-microchip' }
  ];

  const PRODUCTS = [
    { id: 101, title: 'Sony WH-1000XM6', price: 399, oldPrice: 499, rating: 5, reviews: 324, img: 'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?auto=format&fit=crop&w=600&q=80', category: 'audio', badge: 'Best Seller' },
    { id: 102, title: 'Apple Watch Ultra 2', price: 749, oldPrice: 799, rating: 5, reviews: 512, img: 'https://images.unsplash.com/photo-1546868871-7041f2a55e12?auto=format&fit=crop&w=600&q=80', category: 'wearables', badge: 'New' },
    { id: 103, title: 'Razer Blade 16', price: 2799, oldPrice: 3199, rating: 4.8, reviews: 210, img: 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80', category: 'gaming' },
    { id: 104, title: 'Off‑White Hoodie', price: 420, oldPrice: 650, rating: 4.7, reviews: 89, img: 'https://images.unsplash.com/photo-1556905055-8f358a7a47b2?auto=format&fit=crop&w=600&q=80', category: 'fashion', badge: 'Limited' },
    { id: 105, title: 'Dyson V15 Detect', price: 599, oldPrice: 749, rating: 4.9, reviews: 178, img: 'https://images.unsplash.com/photo-1558317374-067fb5f30001?auto=format&fit=crop&w=600&q=80', category: 'smart-home' },
    { id: 106, title: 'Bose QC Ultra', price: 379, oldPrice: 429, rating: 4.9, reviews: 267, img: 'https://images.unsplash.com/photo-1583394838336-acd977736f90?auto=format&fit=crop&w=600&q=80', category: 'audio' }
  ];

  const TESTIMONIALS = [
    { name: 'Sophia Chen', text: 'Absolutely love the minimalist design and fast shipping. My new favorite store.', rating: 5, avatar: 'https://randomuser.me/api/portraits/women/68.jpg' },
    { name: 'James Walker', text: 'The flash sale was insane! Grabbed the MacBook at incredible price.', rating: 5, avatar: 'https://randomuser.me/api/portraits/men/32.jpg' },
    { name: 'Elena Rodriguez', text: 'Customer support helped me within minutes. Premium experience all the way.', rating: 4.9, avatar: 'https://randomuser.me/api/portraits/women/44.jpg' }
  ];

  // state
  let cartCount = 0;

  // DOM refs
  const categoryGrid = document.getElementById('categoryGrid');
  const productGrid = document.getElementById('productGrid');
  const cartCountSpan = document.getElementById('cartCountDisplay');
  const searchInput = document.getElementById('globalSearch');

  // ————————————————————————————————————————————
  // RENDER
  // ————————————————————————————————————————————
  function renderCategories() {
    categoryGrid.innerHTML = CATEGORIES.map(c => `
      <div class="category-card" data-cat="${c.name}">
        <div class="category-icon"><i class="fas ${c.icon}"></i></div>
        <h4>${c.name}</h4>
        <span style="font-size:13px; color:var(--text-secondary);">explore →</span>
      </div>
    `).join('');
    document.querySelectorAll('.category-card').forEach(el => {
      el.addEventListener('click', () => {
        const name = el.getAttribute('data-cat');
        searchInput.value = name;
        filterProducts(name);
        document.getElementById('productsSection').scrollIntoView({ behavior: 'smooth' });
      });
    });
  }

  function renderProducts(list) {
    productGrid.innerHTML = list.map(p => `
      <div class="product-card">
        ${p.badge ? `<div style="position:absolute; top:12px; left:12px; background:var(--gradient-brand); color:white; padding:4px 14px; border-radius:40px; font-size:0.7rem; font-weight:700; z-index:2; letter-spacing:0.3px;">${p.badge}</div>` : ''}
        <img class="product-img" src="${p.img}" alt="${p.title}" loading="lazy" />
        <div class="product-info">
          <div class="product-title">${p.title}</div>
          <div class="price-row">
            <span class="price-tag">$${p.price.toLocaleString()}</span>
            ${p.oldPrice ? `<span class="old-price-tag">$${p.oldPrice.toLocaleString()}</span>` : ''}
          </div>
          <div class="rating-stars"><i class="fas fa-star"></i> ${p.rating} (${p.reviews})</div>
          <div class="product-actions">
            <button class="btn-add" data-id="${p.id}"><i class="fas fa-cart-shopping"></i> Add</button>
            <button class="btn-wishlist"><i class="far fa-heart"></i></button>
          </div>
        </div>
      </div>
    `).join('');

    document.querySelectorAll('.btn-add[data-id]').forEach(btn => {
      btn.addEventListener('click', (e) => {
        e.stopPropagation();
        const id = parseInt(btn.dataset.id);
        addToCartById(id, btn);
      });
    });
  }

  function addToCartById(id, btnEl) {
    const product = PRODUCTS.find(p => p.id === id);
    if (!product) return;
    cartCount++;
    cartCountSpan.innerText = cartCount;
    if (btnEl) {
      const orig = btnEl.innerHTML;
      btnEl.innerHTML = '<i class="fas fa-check"></i> Added!';
      setTimeout(() => { btnEl.innerHTML = orig; }, 1200);
    }
    showToast(`${product.title} added ✨`);
  }

  function showToast(msg) {
    const toast = document.createElement('div');
    toast.textContent = msg;
    Object.assign(toast.style, {
      position: 'fixed', bottom: '24px', left: '50%', transform: 'translateX(-50%)',
      background: 'var(--bg-surface)', color: 'var(--text-primary)',
      padding: '14px 28px', borderRadius: '60px', fontWeight: '600',
      boxShadow: '0 20px 40px -12px rgba(0,0,0,0.2)',
      border: '1px solid var(--border-light)',
      zIndex: '999', backdropFilter: 'blur(12px)',
      fontFamily: 'Inter, sans-serif'
    });
    document.body.appendChild(toast);
    setTimeout(() => toast.remove(), 2200);
  }

  function filterProducts(query) {
    const q = query.trim().toLowerCase();
    if (!q) { renderProducts(PRODUCTS); return; }
    const filtered = PRODUCTS.filter(p => p.title.toLowerCase().includes(q) || p.category.toLowerCase().includes(q));
    renderProducts(filtered);
  }

  // ————————————————————————————————————————————
  // COUNTDOWN
  // ————————————————————————————————————————————
  function startCountdown() {
    const target = new Date();
    target.setDate(target.getDate() + 2);
    target.setHours(target.getHours() + 5);
    const update = () => {
      const now = new Date();
      const diff = target - now;
      if (diff <= 0) {
        ['days','hours','minutes','seconds'].forEach(id => document.getElementById(id).innerText = '00');
        return;
      }
      const d = Math.floor(diff / (1000*60*60*24));
      const h = Math.floor((diff / (1000*60*60)) % 24);
      const m = Math.floor((diff / (1000*60)) % 60);
      const s = Math.floor((diff / 1000) % 60);
      document.getElementById('days').innerText = String(d).padStart(2,'0');
      document.getElementById('hours').innerText = String(h).padStart(2,'0');
      document.getElementById('minutes').innerText = String(m).padStart(2,'0');
      document.getElementById('seconds').innerText = String(s).padStart(2,'0');
    };
    update();
    setInterval(update, 1000);
  }

  // ————————————————————————————————————————————
  // TESTIMONIALS
  // ————————————————————————————————————————————
  function renderTestimonials() {
    const container = document.getElementById('testimonialList');
    container.innerHTML = TESTIMONIALS.map(t => `
      <div class="testimonial-card">
        <div style="display
