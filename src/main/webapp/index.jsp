<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Farm Fresh • Direct from Farm</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&amp;family=Inter:wght@400;500;600&amp;display=swap" rel="stylesheet">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        :root {
            --primary: #1B5E20;
            --secondary: #43A047;
            --accent: #66BB6A;
            --light: #F1FAF1;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(to bottom, #f8fff8, #eefbea);
            color: #333;
            line-height: 1.6;
        }

        h1, h2, h3, h4 {
            font-family: 'Playfair Display', serif;
        }

        /* Navbar */
        .navbar {
            background: linear-gradient(135deg, #1B5E20 0%, #2E7D32 100%);
            padding: 15px 0;
            box-shadow: 0 4px 20px rgba(27, 94, 32, 0.15);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1030;
        }

        .navbar-brand {
            color: white !important;
            font-size: 1.7rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .nav-link {
            color: white !important;
            font-weight: 500;
            margin: 0 8px;
            font-size: 15px;
            transition: 0.3s;
        }

        .nav-link:hover {
            color: #C8E6C9 !important;
        }

        .buyer-login {
            color: #E8F5E9 !important;
            font-weight: 600;
            border: 2px solid rgba(255,255,255,0.4);
            border-radius: 30px;
            padding: 6px 20px !important;
            transition: 0.3s;
        }

        .buyer-login:hover {
            background: rgba(255,255,255,0.15);
            color: white !important;
            border-color: white;
        }

        /* Hero Section */
        .hero {
            height: 100vh;
            min-height: 700px;
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.6)),
                        url('https://images.unsplash.com/photo-1500937386664-56d1dfef3854?auto=format&fit=crop&q=80&w=1600') center/cover no-repeat;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            position: relative;
        }

        .hero::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 120px;
            background: linear-gradient(transparent, #f8fff8);
        }

        .hero-content {
            max-width: 900px;
            z-index: 2;
        }

        .hero h1 {
            font-size: clamp(3rem, 8vw, 5.5rem);
            font-weight: 700;
            text-shadow: 0 4px 20px rgba(0,0,0,0.4);
            margin-bottom: 1.5rem;
        }

        .hero p {
            font-size: 1.4rem;
            margin-bottom: 2.5rem;
            opacity: 0.95;
            text-shadow: 0 2px 10px rgba(0,0,0,0.3);
        }

        .hero-btn .btn {
            padding: 14px 38px;
            border-radius: 50px;
            font-size: 1.1rem;
            font-weight: 600;
            margin: 0 10px;
            transition: 0.3s ease;
        }

        .hero-btn .btn-success {
            background: var(--secondary);
            border-color: var(--secondary);
        }

        .hero-btn .btn-success:hover {
            background: var(--primary);
            transform: scale(1.05);
        }

        .hero-btn .btn-light:hover {
            transform: scale(1.05);
        }

        /* Section Title */
        .section-title {
            font-size: 2.8rem;
            color: var(--primary);
            position: relative;
            display: inline-block;
        }

        .section-title::after {
            content: '';
            position: absolute;
            bottom: -12px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: var(--accent);
            border-radius: 2px;
        }

        /* Cards */
        .product-card {
            border: none;
            border-radius: 24px;
            overflow: hidden;
            background: white;
            box-shadow: 0 10px 30px rgba(0,0,0,0.06);
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .product-card:hover {
            transform: translateY(-12px);
            box-shadow: 0 20px 40px rgba(27, 94, 32, 0.15);
        }

        .product-card img {
            height: 250px;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .product-card:hover img {
            transform: scale(1.06);
        }

        .card-body {
            padding: 1.8rem;
        }

        .price {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--secondary);
        }

        /* About */
        .about {
            padding: 120px 0;
            background: white;
        }

        .about-img {
            border-radius: 24px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        }

        /* Features */
        .feature-box {
            background: white;
            padding: 40px 25px;
            border-radius: 24px;
            text-align: center;
            height: 100%;
            box-shadow: 0 8px 25px rgba(0,0,0,0.04);
            transition: all 0.4s ease;
        }

        .feature-box:hover {
            transform: translateY(-8px);
            background: #E8F5E9;
        }

        .feature-box i {
            font-size: 3.5rem;
            background: linear-gradient(135deg, #43A047, #66BB6A);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1.5rem;
            display: inline-block;
        }

        /* Stats */
        .stats {
            background: linear-gradient(135deg, #1B5E20, #43A047);
            padding: 90px 0;
            color: white;
        }

        .stat-number {
            font-size: 3.5rem;
            font-weight: 700;
            font-family: 'Playfair Display', serif;
        }

        /* Footer */
        footer {
            background: #0F3D1A;
            color: #C8E6C9;
            padding: 80px 0 30px;
        }

        .footer-brand {
            font-size: 2rem;
            font-weight: 700;
        }

        footer a {
            transition: 0.3s;
        }

        footer a:hover {
            color: white !important;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="">
                🌾 Farm Fresh
            </a>
            <button class="navbar-toggler text-white border-white" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <i class="bi bi-list"></i>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item"><a class="nav-link" href="">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="#about">Our Story</a></li>
                    <li class="nav-item"><a class="nav-link" href="#products">Harvests</a></li>
                    <li class="nav-item"><a class="nav-link" href="#features">Why Us</a></li>
                    <li class="nav-item ms-2">
                        <a class="nav-link buyer-login" href="login">
                            <i class="bi bi-person-fill me-1"></i> Sign In / Register
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero -->
    <section class="hero">
        <div class="container hero-content">
            <h1>Fresh From Farm To Your Table</h1>
            <p>100% natural and organic produce sourced directly from farmers.<br>Fair trade pricing, transparent supply chain, and local support.</p>
            <div class="hero-btn">
                <a href="#products" class="btn btn-success btn-lg">Shop Fresh Produce</a>
                <a href="login?tab=signup&role=farmer" class="btn btn-light btn-lg">Sell on FarmFresh</a>
            </div>
        </div>
    </section>

    <!-- About -->
    <section class="about" id="about">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-6">
                    <img src="https://images.unsplash.com/photo-1592417817098-8f3d6eb19675?auto=format&fit=crop&q=80&w=600" class="img-fluid about-img" alt="Farmers working in field">
                </div>
                <div class="col-lg-6">
                    <h2 class="section-title mb-4">Our Story</h2>
                    <p class="lead mt-4">Farm Fresh is a state-of-the-art agricultural web portal designed to directly link Indian farming households with retail and bulk food buyers.</p>
                    <p class="text-muted">By eliminating complex middleman logistics, we ensure that hard-working farmers earn significantly higher wages while buyers receive fresh, farm-picked produce at wholesale market rates.</p>
                    <div class="row mt-4 pt-2">
                        <div class="col-6">
                            <ul class="list-unstyled">
                                <li class="mb-3"><i class="bi bi-check-circle-fill text-success me-2"></i>Direct Farm-to-Home</li>
                                <li class="mb-3"><i class="bi bi-check-circle-fill text-success me-2"></i>Organic &amp; Healthy Daily</li>
                            </ul>
                        </div>
                        <div class="col-6">
                            <ul class="list-unstyled">
                                <li class="mb-3"><i class="bi bi-check-circle-fill text-success me-2"></i>Farmer Empowerment</li>
                                <li class="mb-3"><i class="bi bi-check-circle-fill text-success me-2"></i>100% Traceable supply</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Products -->
    <section id="products" class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="section-title">Fresh Harvests</h2>
                <p class="text-muted mt-3">Handpicked daily from green farms across India</p>
            </div>

            <div class="row g-4">
                <c:forEach var="prod" items="${products}">
                    <div class="col-md-3">
                        <div class="product-card h-100">
                            <img src="${prod.imageUrl}" class="w-100" alt="${prod.productName}">
                            <div class="card-body text-center d-flex flex-column justify-content-between h-100">
                                <div>
                                    <span class="badge bg-success bg-opacity-10 text-success mb-2 px-3 py-2 rounded-pill">${prod.category}</span>
                                    <h4 class="h5 mt-2">${prod.productName}</h4>
                                    <p class="text-muted small text-truncate-2">${prod.description}</p>
                                </div>
                                <div class="mt-3">
                                    <p class="price mb-3">₹${prod.price} <span class="fs-6 fw-normal text-muted">/ kg</span></p>
                                    <a href="login" class="btn btn-success w-100 rounded-pill">Buy Now</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty products}">
                    <div class="col-12 text-center py-5">
                        <i class="bi bi-basket3 text-muted" style="font-size: 3rem;"></i>
                        <p class="text-muted fs-5 mt-3">No active harvests listed today. Click below to explore login portals.</p>
                        <a href="login" class="btn btn-outline-success mt-2 rounded-pill px-4">Browse Login Dashboard</a>
                    </div>
                </c:if>
            </div>
        </div>
    </section>

    <!-- Features -->
    <section class="py-5 bg-light" id="features">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="section-title">Why Choose Farm Fresh?</h2>
            </div>
            <div class="row g-4 mt-2">
                <div class="col-md-4">
                    <div class="feature-box">
                        <i class="bi bi-droplet"></i>
                        <h4 class="mb-3">100% Organic &amp; Fresh</h4>
                        <p class="text-muted">Harvested within 24 hours of your purchase, delivering unmatched freshness straight to your doorstep.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-box">
                        <i class="bi bi-currency-rupee"></i>
                        <h4 class="mb-3">Fair Market Prices</h4>
                        <p class="text-muted">Farmers earn 30-40% more while buyers pay lower wholesale rates than traditional physical retail shops.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-box">
                        <i class="bi bi-truck"></i>
                        <h4 class="mb-3">Express Logistical Care</h4>
                        <p class="text-muted">Cold storage transport network ensures that fruits and vegetables retain peak moisture and vitamins.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats -->
    <section class="stats">
        <div class="container">
            <div class="row text-center">
                <div class="col-md-3 mb-4">
                    <div class="stat-number">1,200+</div>
                    <p class="fs-5 mb-0">Active Farmers</p>
                </div>
                <div class="col-md-3 mb-4">
                    <div class="stat-number">25K+</div>
                    <p class="fs-5 mb-0">Orders Delivered</p>
                </div>
                <div class="col-md-3 mb-4">
                    <div class="stat-number">4.8 <i class="bi bi-star-fill fs-4"></i></div>
                    <p class="fs-5 mb-0">Buyer Satisfaction</p>
                </div>
                <div class="col-md-3 mb-4">
                    <div class="stat-number">95+</div>
                    <p class="fs-5 mb-0">Cities Connected</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-6">
                    <h4 class="footer-brand text-white">🌾 Farm Fresh</h4>
                    <p class="mt-3">Bridging the gap between rural farmers and modern consumer demands with transparency, security, and absolute freshness.</p>
                </div>
                <div class="col-lg-3">
                    <h5 class="text-white mb-3">Quick Links</h5>
                    <ul class="list-unstyled">
                        <li class="mb-2"><a href="login?tab=signup&role=farmer" class="text-decoration-none text-light opacity-75">Farmer Portal</a></li>
                        <li class="mb-2"><a href="login?tab=signup&role=buyer" class="text-decoration-none text-light opacity-75">Buyer Portal</a></li>
                        <li class="mb-2"><a href="login" class="text-decoration-none text-light opacity-75">Account Dashboard</a></li>
                    </ul>
                </div>
                <div class="col-lg-3">
                    <h5 class="text-white mb-3">Contact Support</h5>
                    <p class="mb-2 opacity-75"><i class="bi bi-envelope-fill me-2"></i>support@farmfresh.in</p>
                    <p class="opacity-75"><i class="bi bi-telephone-fill me-2"></i>+91 98765 43210</p>
                </div>
            </div>
            <hr class="my-4 border-light opacity-25">
            <div class="text-center opacity-75">
                <p class="mb-0">© 2026 Farm Fresh • Direct farm procurement platform. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
