<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Farm Fresh • Buyer Console</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&amp;family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet">
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        :root {
            --primary: #1B5E20;
            --secondary: #43A047;
            --accent: #E8F5E9;
            --dark: #0D260E;
            --text-muted: #6C757D;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: #F4F7F4;
            color: #333;
        }

        .navbar {
            background: linear-gradient(135deg, var(--primary) 0%, var(--dark) 100%);
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
        }

        .dashboard-header {
            background: white;
            border-bottom: 1px solid #E2E8E2;
            padding: 20px 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.02);
        }

        .tab-btn {
            border: none;
            background: none;
            font-weight: 600;
            color: var(--text-muted);
            padding: 10px 20px;
            border-radius: 30px;
            transition: 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .tab-btn.active {
            background: var(--primary);
            color: white;
            box-shadow: 0 4px 12px rgba(27,94,32,0.2);
        }

        .category-pill {
            background: white;
            border: 2px solid #E2E8E2;
            border-radius: 30px;
            padding: 8px 20px;
            font-weight: 600;
            color: #555;
            text-decoration: none;
            transition: 0.3s;
        }

        .category-pill:hover, .category-pill.active {
            border-color: var(--secondary);
            background: var(--accent);
            color: var(--primary);
        }

        .product-card {
            border: none;
            border-radius: 20px;
            background: white;
            box-shadow: 0 8px 25px rgba(0,0,0,0.03);
            overflow: hidden;
            transition: 0.3s ease;
        }

        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 30px rgba(27,94,32,0.1);
        }

        .product-card img {
            height: 200px;
            object-fit: cover;
        }

        .stock-badge {
            font-size: 11px;
            padding: 5px 12px;
            border-radius: 30px;
            font-weight: 600;
        }

        .cart-qty-btn {
            background: #E8F5E9;
            border: none;
            color: var(--primary);
            width: 32px;
            height: 32px;
            border-radius: 8px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: 0.3s;
        }

        .cart-qty-btn:hover {
            background: var(--secondary);
            color: white;
        }

        /* Order tracking step */
        .step-container {
            display: flex;
            justify-content: space-between;
            position: relative;
            margin-top: 30px;
            margin-bottom: 10px;
        }

        .step-container::before {
            content: '';
            position: absolute;
            top: 15px;
            left: 0;
            right: 0;
            height: 4px;
            background: #E2E8E2;
            z-index: 1;
        }

        .step-bar-fill {
            position: absolute;
            top: 15px;
            left: 0;
            height: 4px;
            background: var(--secondary);
            z-index: 2;
            transition: 0.5s ease;
        }

        .step-node {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: white;
            border: 3px solid #E2E8E2;
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 3;
            font-weight: 700;
            font-size: 14px;
            color: var(--text-muted);
            transition: 0.3s;
        }

        .step-node.active {
            border-color: var(--secondary);
            background: var(--secondary);
            color: white;
            box-shadow: 0 0 10px rgba(67,160,71,0.4);
        }

        .step-label {
            font-size: 12px;
            font-weight: 600;
            color: var(--text-muted);
            text-align: center;
            margin-top: 8px;
        }

        .step-node.active + .step-label {
            color: var(--primary);
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark py-3">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/">
                <span>🌾 Farm Fresh</span>
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarText">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarText">
                <span class="navbar-text ms-3 d-none d-lg-inline text-white-50">
                    Retail Buyer Terminal
                </span>
                <ul class="navbar-nav ms-auto align-items-center gap-3">
                    <li class="nav-item">
                        <div class="text-end text-white lh-sm">
                            <div class="fw-bold">${sessionScope.buyer.user.name}</div>
                            <small class="text-white-50 fs-7">${sessionScope.buyer.companyName}</small>
                        </div>
                    </li>
                    <li class="nav-item border-start ps-3">
                        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light rounded-pill px-3 py-1.5 btn-sm">
                            <i class="bi bi-box-arrow-right me-1"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Dashboard Header Tabs -->
    <div class="dashboard-header">
        <div class="container d-flex flex-wrap justify-content-between align-items-center gap-3">
            <div>
                <h1 class="h3 fw-bold mb-0 text-success">Welcome Back, ${sessionScope.buyer.user.name}!</h1>
                <p class="text-muted small mb-0">Browse fresh farm products, manage your retail cart, and track shipments.</p>
            </div>
            <div class="d-flex gap-2">
                <a href="?tab=market" class="tab-btn text-decoration-none ${activeTab == 'market' ? 'active' : ''}">
                    <i class="bi bi-shop"></i> Market
                </a>
                <a href="?tab=cart" class="tab-btn text-decoration-none position-relative ${activeTab == 'cart' ? 'active' : ''}">
                    <i class="bi bi-cart3"></i> My Cart
                    <c:if test="${fn:length(cartItems) > 0}">
                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" style="margin-top: 5px;">
                            ${fn:length(cartItems)}
                        </span>
                    </c:if>
                </a>
                <a href="?tab=orders" class="tab-btn text-decoration-none ${activeTab == 'orders' ? 'active' : ''}">
                    <i class="bi bi-clock-history"></i> My Orders
                </a>
            </div>
        </div>
    </div>

    <!-- Main Content Grid -->
    <div class="container py-4">

        <!-- 1. Market Tab View -->
        <c:if test="${activeTab == 'market'}">
            <!-- Alert trigger -->
            <c:if test="${param.added == 'true'}">
                <div class="alert alert-success alert-dismissible fade show rounded-3 mb-4" role="alert">
                    <i class="bi bi-cart-check-fill me-2"></i> Product successfully added to your shopping cart!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Category Filter Row -->
            <div class="d-flex flex-wrap gap-2 mb-4 pb-1">
                <c:forEach var="cat" items="${['All', 'Vegetables', 'Fruits', 'Grains', 'Others']}">
                    <a href="?tab=market&category=${cat}" class="category-pill ${activeCategory == cat ? 'active' : ''}">
                        ${cat}
                    </a>
                </c:forEach>
            </div>

            <!-- Products Listing Grid -->
            <div class="row g-4">
                <c:forEach var="prod" items="${products}">
                    <div class="col-sm-6 col-md-4 col-lg-3">
                        <div class="product-card h-100 d-flex flex-column justify-content-between">
                            <div>
                                <div class="position-relative">
                                    <img src="${prod.imageUrl}" class="w-100" alt="${prod.productName}">
                                    <span class="position-absolute top-0 end-0 m-3 badge bg-white text-dark shadow-sm px-3 py-2 rounded-pill fw-bold">
                                        ₹${prod.price}/kg
                                    </span>
                                </div>
                                <div class="p-3">
                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                        <span class="text-success small fw-semibold">${prod.category}</span>
                                        <c:choose>
                                            <c:when test="${prod.quantity > 50}">
                                                <span class="stock-badge bg-success bg-opacity-10 text-success">In Stock (${prod.quantity} kg)</span>
                                            </c:when>
                                            <c:when test="${prod.quantity > 0}">
                                                <span class="stock-badge bg-warning bg-opacity-10 text-warning">Low Stock (${prod.quantity} kg)</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="stock-badge bg-danger bg-opacity-10 text-danger">Out of Stock</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <h5 class="h6 mb-2 fw-bold text-truncate">${prod.productName}</h5>
                                    <p class="text-muted small text-truncate-2 mb-3">${prod.description}</p>
                                    
                                    <div class="border-top pt-2">
                                        <div class="d-flex align-items-center gap-2 mb-1">
                                            <i class="bi bi-person text-success"></i>
                                            <span class="small fw-semibold text-truncate">${prod.farmer.user.name}</span>
                                        </div>
                                        <div class="d-flex align-items-center gap-2">
                                            <i class="bi bi-geo-alt text-danger"></i>
                                            <span class="small text-muted text-truncate">${prod.farmer.location}</span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="p-3 pt-0">
                                <c:choose>
                                    <c:when test="${prod.quantity > 0}">
                                        <form action="cart/add" method="POST" class="d-flex gap-2">
                                            <input type="hidden" name="productId" value="${prod.id}">
                                            <select class="form-select btn-sm py-1" name="quantity" style="width: 75px; border-radius: 8px;">
                                                <c:forEach var="i" begin="1" end="${prod.quantity < 10 ? prod.quantity : 10}">
                                                    <option value="${i}">${i} kg</option>
                                                </c:forEach>
                                            </select>
                                            <button type="submit" class="btn btn-success btn-sm w-100 rounded-2 py-2">
                                                <i class="bi bi-cart-plus me-1"></i> Add
                                            </button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <button class="btn btn-secondary btn-sm w-100 rounded-2 py-2" disabled>Sold Out</button>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </c:forEach>

                <c:if test="${empty products}">
                    <div class="col-12 text-center py-5">
                        <i class="bi bi-basket-fill text-muted" style="font-size: 3.5rem;"></i>
                        <p class="text-muted fs-5 mt-3">No harvests currently fit the criteria. Try changing filters!</p>
                    </div>
                </c:if>
            </div>
        </c:if>

        <!-- 2. Shopping Cart Tab View -->
        <c:if test="${activeTab == 'cart'}">
            <c:if test="${param.orderError == 'true'}">
                <div class="alert alert-danger alert-dismissible fade show rounded-3 mb-4" role="alert">
                    <i class="bi bi-exclamation-octagon-fill me-2"></i> Failed to checkout. Insufficient product stock detected!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:choose>
                <c:when test="${not empty cartItems}">
                    <div class="row g-4">
                        <!-- Items Table -->
                        <div class="col-lg-8">
                            <div class="card border-0 rounded-4 shadow-sm p-4">
                                <h4 class="fw-bold mb-4 text-success">Shopping Cart Items</h4>
                                <div class="table-responsive">
                                    <table class="table align-middle">
                                        <thead>
                                            <tr class="text-muted">
                                                <th>Product</th>
                                                <th>Unit Price</th>
                                                <th class="text-center" style="width: 150px;">Quantity</th>
                                                <th class="text-end">Subtotal</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="item" items="${cartItems}">
                                                <tr>
                                                    <td>
                                                        <div class="d-flex align-items-center gap-3">
                                                            <img src="${item.product.imageUrl}" class="rounded-3" style="width: 60px; height: 60px; object-fit: cover;" alt="">
                                                            <div>
                                                                <h6 class="fw-bold mb-0">${item.product.productName}</h6>
                                                                <small class="text-muted">${item.product.category}</small>
                                                            </div>
                                                        </div>
                                                    </td>
                                                    <td>₹${item.product.price} / kg</td>
                                                    <td>
                                                        <div class="d-flex align-items-center justify-content-center gap-2">
                                                            <!-- Decrement form -->
                                                            <form action="cart/update" method="POST" class="m-0">
                                                                <input type="hidden" name="cartId" value="${item.id}">
                                                                <input type="hidden" name="quantity" value="${item.quantity - 1}">
                                                                <button type="submit" class="cart-qty-btn" ${item.quantity <= 1 ? 'disabled' : ''}>-</button>
                                                            </form>
                                                            <span class="fw-bold fs-6 mx-1">${item.quantity} kg</span>
                                                            <!-- Increment form -->
                                                            <form action="cart/update" method="POST" class="m-0">
                                                                <input type="hidden" name="cartId" value="${item.id}">
                                                                <input type="hidden" name="quantity" value="${item.quantity + 1}">
                                                                <button type="submit" class="cart-qty-btn" ${item.quantity >= item.product.quantity ? 'disabled' : ''}>+</button>
                                                            </form>
                                                        </div>
                                                        <div class="text-center mt-1">
                                                            <form action="cart/remove" method="POST" class="m-0">
                                                                <input type="hidden" name="cartId" value="${item.id}">
                                                                <button type="submit" class="btn btn-link btn-sm text-danger text-decoration-none p-0">
                                                                    <i class="bi bi-trash3 me-1"></i> Remove
                                                                </button>
                                                            </form>
                                                        </div>
                                                    </td>
                                                    <td class="text-end fw-bold text-success">₹${item.quantity * item.product.price}</td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                        <!-- Checkout & Billing Card -->
                        <div class="col-lg-4">
                            <form action="checkout" method="POST">
                                <div class="card border-0 rounded-4 shadow-sm p-4 mb-4">
                                    <h4 class="fw-bold mb-4 text-success">Order Billing</h4>
                                    
                                    <div class="d-flex justify-content-between mb-2">
                                        <span class="text-muted">Manure Cart Value</span>
                                        <span class="fw-bold">₹${cartTotal}</span>
                                    </div>
                                    <div class="d-flex justify-content-between mb-2">
                                        <span class="text-muted">Express Cold Delivery</span>
                                        <span class="fw-semibold text-success">${cartTotal >= 200 ? 'FREE' : '₹50'}</span>
                                    </div>
                                    <hr class="my-3">
                                    <div class="d-flex justify-content-between mb-4">
                                        <h5 class="fw-bold text-success">Total Amount</h5>
                                        <h5 class="fw-bold text-success">₹${cartTotal + (cartTotal >= 200 ? 0 : 50)}</h5>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">Fulfillment Address</label>
                                        <textarea class="form-control" rows="2" placeholder="Enter complete physical shipping address" required></textarea>
                                    </div>

                                    <div class="mb-4">
                                        <label class="form-label">Simulated Payment Channel</label>
                                        <select class="form-select" name="paymentMethod" required>
                                            <option value="UPI Gateway" selected>Simulated UPI Payment</option>
                                            <option value="Credit/Debit Card">Simulated Credit Card</option>
                                            <option value="Cash on Delivery">Cash on Delivery (COD)</option>
                                        </select>
                                    </div>

                                    <button type="submit" class="btn btn-success w-100 rounded-3 py-3 fw-bold fs-6 shadow-sm">
                                        <i class="bi bi-wallet2 me-2"></i> Pay &amp; Confirm Purchase
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="text-center bg-white rounded-4 shadow-sm p-5 py-6">
                        <i class="bi bi-cart-x text-muted" style="font-size: 4.5rem;"></i>
                        <h4 class="fw-bold mt-4">Your Shopping Cart is Empty</h4>
                        <p class="text-muted">Head back to the fields market and add fresh harvests to your cart!</p>
                        <a href="?tab=market" class="btn btn-success rounded-pill px-4 mt-2">Go to Market</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </c:if>

        <!-- 3. Order History Tab View -->
        <c:if test="${activeTab == 'orders'}">
            <c:if test="${param.orderSuccess == 'true'}">
                <div class="alert alert-success alert-dismissible fade show rounded-3 mb-4" role="alert">
                    <i class="bi bi-check2-circle me-2"></i> Thank you! Your payment was verified and the purchase is confirmed!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:choose>
                <c:when test="${not empty orders}">
                    <h4 class="fw-bold mb-4 text-success">Purchase Order Shipments</h4>
                    <div class="row g-4">
                        <c:forEach var="order" items="${orders}">
                            <div class="col-12">
                                <div class="card border-0 rounded-4 shadow-sm p-4">
                                    <div class="row align-items-center g-3">
                                        <!-- Product info -->
                                        <div class="col-md-4">
                                            <div class="d-flex align-items-center gap-3">
                                                <img src="${order.product.imageUrl}" class="rounded-3" style="width: 70px; height: 70px; object-fit: cover;" alt="">
                                                <div>
                                                    <h6 class="fw-bold mb-1">${order.product.productName}</h6>
                                                    <p class="text-muted small mb-0">Qty: <strong>${order.quantity} kg</strong> | Total: <strong>₹${order.totalPrice}</strong></p>
                                                    <small class="text-secondary-emphasis">Order ID: #FF-00${order.id}</small>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Dispatch Status Tracker -->
                                        <div class="col-md-5 px-md-4">
                                            <c:set var="statusPct" value="15" />
                                            <c:if test="${order.status == 'Pending'}"><c:set var="statusPct" value="15" /></c:if>
                                            <c:if test="${order.status == 'Dispatched'}"><c:set var="statusPct" value="60" /></c:if>
                                            <c:if test="${order.status == 'Delivered'}"><c:set var="statusPct" value="100" /></c:if>

                                            <c:choose>
                                                <c:when test="${order.status == 'Cancelled'}">
                                                    <div class="alert alert-danger border-0 rounded-3 py-2 px-3 mb-0 d-inline-block">
                                                        <i class="bi bi-x-circle-fill me-1"></i> This order was Cancelled.
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="position-relative py-2">
                                                        <div class="step-container">
                                                            <div class="step-bar-fill" style="width: ${statusPct}%;"></div>
                                                            
                                                            <div>
                                                                <div class="step-node active"><i class="bi bi-receipt"></i></div>
                                                                <div class="step-label">Ordered</div>
                                                            </div>
                                                            <div>
                                                                <div class="step-node ${order.status == 'Dispatched' || order.status == 'Delivered' ? 'active' : ''}"><i class="bi bi-truck"></i></div>
                                                                <div class="step-label">Shipped</div>
                                                            </div>
                                                            <div>
                                                                <div class="step-node ${order.status == 'Delivered' ? 'active' : ''}"><i class="bi bi-house-check"></i></div>
                                                                <div class="step-label">Delivered</div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>

                                        <!-- Status Indicator Badge -->
                                        <div class="col-md-3 text-md-end">
                                            <c:choose>
                                                <c:when test="${order.status == 'Pending'}">
                                                    <span class="badge bg-warning bg-opacity-10 text-warning px-3 py-2 rounded-pill fs-6">Pending Fulfillment</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Dispatched'}">
                                                    <span class="badge bg-primary bg-opacity-10 text-primary px-3 py-2 rounded-pill fs-6">Out for Delivery</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Delivered'}">
                                                    <span class="badge bg-success bg-opacity-10 text-success px-3 py-2 rounded-pill fs-6">Delivered Successfully</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Cancelled'}">
                                                    <span class="badge bg-danger bg-opacity-10 text-danger px-3 py-2 rounded-pill fs-6">Cancelled</span>
                                                </c:when>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="text-center bg-white rounded-4 shadow-sm p-5 py-6">
                        <i class="bi bi-clock text-muted" style="font-size: 4.5rem;"></i>
                        <h4 class="fw-bold mt-4">No Purchase Orders Found</h4>
                        <p class="text-muted">You haven't purchased anything yet. Refresh your shelves today!</p>
                        <a href="?tab=market" class="btn btn-success rounded-pill px-4 mt-2">Go to Market</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </c:if>

    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
