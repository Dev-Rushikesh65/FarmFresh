<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Farm Fresh • Farmer Console</title>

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

        .stat-card {
            border: none;
            border-radius: 20px;
            background: white;
            box-shadow: 0 8px 25px rgba(0,0,0,0.02);
            padding: 25px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            transition: 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(27,94,32,0.08);
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            background: var(--accent);
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .product-list-card {
            border: none;
            border-radius: 20px;
            background: white;
            box-shadow: 0 8px 25px rgba(0,0,0,0.02);
            overflow: hidden;
        }

        .product-thumb {
            width: 50px;
            height: 50px;
            object-fit: cover;
            border-radius: 8px;
        }

        .modal-content {
            border-radius: 24px;
            border: none;
            overflow: hidden;
        }

        .modal-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--dark) 100%);
            color: white;
            border: none;
            padding: 20px 25px;
        }

        .modal-title {
            font-family: 'Playfair Display', serif;
            font-weight: 700;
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
                    Farmer Operations Portal
                </span>
                <ul class="navbar-nav ms-auto align-items-center gap-3">
                    <li class="nav-item">
                        <div class="text-end text-white lh-sm">
                            <div class="fw-bold">${sessionScope.farmer.user.name}</div>
                            <small class="text-white-50 fs-7"><i class="bi bi-geo-alt text-danger me-1"></i>${sessionScope.farmer.farmName} (${sessionScope.farmer.location})</small>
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
                <h1 class="h3 fw-bold mb-0 text-success">${sessionScope.farmer.farmName} Dashboard</h1>
                <p class="text-muted small mb-0">Experience: <strong>${sessionScope.farmer.experience}</strong> | Managing crop pricing, lists, and incoming wholesale orders.</p>
            </div>
            <div class="d-flex gap-2">
                <a href="?tab=stats" class="tab-btn text-decoration-none ${activeTab == 'stats' ? 'active' : ''}">
                    <i class="bi bi-graph-up-arrow"></i> Performance
                </a>
                <a href="?tab=catalog" class="tab-btn text-decoration-none ${activeTab == 'catalog' ? 'active' : ''}">
                    <i class="bi bi-tags"></i> My Catalog
                </a>
                <a href="?tab=orders" class="tab-btn text-decoration-none position-relative ${activeTab == 'orders' ? 'active' : ''}">
                    <i class="bi bi-truck-flatbed"></i> Received Orders
                    <c:if test="${pendingOrders > 0}">
                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" style="margin-top: 5px;">
                            ${pendingOrders}
                        </span>
                    </c:if>
                </a>
            </div>
        </div>
    </div>

    <!-- Main Content Grid -->
    <div class="container py-4">

        <!-- Banner Alerts -->
        <c:if test="${param.prodAdded == 'true'}">
            <div class="alert alert-success alert-dismissible fade show rounded-3 mb-4" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i> Harvest item successfully added to your public catalog!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.prodUpdated == 'true'}">
            <div class="alert alert-success alert-dismissible fade show rounded-3 mb-4" role="alert">
                <i class="bi bi-pencil-square me-2"></i> Harvest details updated successfully!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.prodDeleted == 'true'}">
            <div class="alert alert-warning alert-dismissible fade show rounded-3 mb-4" role="alert">
                <i class="bi bi-trash3-fill me-2"></i> Harvest item deleted from your catalog.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${param.orderUpdated == 'true'}">
            <div class="alert alert-success alert-dismissible fade show rounded-3 mb-4" role="alert">
                <i class="bi bi-arrow-repeat me-2"></i> Order status updated and buyer notified!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- 1. Performance Statistics Tab -->
        <c:if test="${activeTab == 'stats'}">
            <div class="row g-4 mb-5">
                <div class="col-sm-6 col-lg-3">
                    <div class="stat-card">
                        <div>
                            <span class="text-muted small fw-semibold">Delivered Revenue</span>
                            <h3 class="fw-bold mb-0 text-success mt-1">₹${totalSales}</h3>
                        </div>
                        <div class="stat-icon"><i class="bi bi-cash-stack"></i></div>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                    <div class="stat-card">
                        <div>
                            <span class="text-muted small fw-semibold">Listed Crops</span>
                            <h3 class="fw-bold mb-0 text-dark mt-1">${activeProducts} Items</h3>
                        </div>
                        <div class="stat-icon"><i class="bi bi-leaf"></i></div>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                    <div class="stat-card">
                        <div>
                            <span class="text-muted small fw-semibold">Active Orders</span>
                            <h3 class="fw-bold mb-0 text-warning mt-1">${pendingOrders} Pending</h3>
                        </div>
                        <div class="stat-icon"><i class="bi bi-box-seam"></i></div>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                    <div class="stat-card">
                        <div>
                            <span class="text-muted small fw-semibold">Orders Completed</span>
                            <h3 class="fw-bold mb-0 text-primary mt-1">${completedOrders} Done</h3>
                        </div>
                        <div class="stat-icon"><i class="bi bi-patch-check"></i></div>
                    </div>
                </div>
            </div>

            <!-- Sales Pitch/Overview Card -->
            <div class="card border-0 rounded-4 shadow-sm p-4 p-md-5 bg-white mb-4">
                <div class="row align-items-center g-4">
                    <div class="col-md-7">
                        <h4 class="fw-bold text-success mb-3"><i class="bi bi-flower1 me-2"></i>Empower Your Agricultural Business</h4>
                        <p class="text-muted mb-4">Farm Fresh provides you with complete autonomy over your crop pricing and logistics. By listing your harvests in real-time, you skip wholesale brokers and keep 100% of your listed earnings.</p>
                        <a href="?tab=catalog" class="btn btn-success px-4 py-2.5 rounded-pill fw-bold"><i class="bi bi-plus-circle me-1"></i> Manage Listings</a>
                    </div>
                    <div class="col-md-5 text-center">
                        <img src="https://images.unsplash.com/photo-1595855759920-86582396756a?auto=format&fit=crop&q=80&w=400" class="img-fluid rounded-4 shadow-sm" style="max-height: 220px; object-fit: cover;" alt="">
                    </div>
                </div>
            </div>
        </c:if>

        <!-- 2. Product Catalog Tab -->
        <c:if test="${activeTab == 'catalog'}">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4 class="fw-bold mb-0 text-success">Listed Harvest Catalog</h4>
                <button class="btn btn-success rounded-pill px-4" data-bs-toggle="modal" data-bs-target="#addProductModal">
                    <i class="bi bi-plus-circle-fill me-1"></i> Add New Harvest
                </button>
            </div>

            <div class="product-list-card card p-4">
                <c:choose>
                    <c:when test="${not empty products}">
                        <div class="table-responsive">
                            <table class="table align-middle">
                                <thead>
                                    <tr class="text-muted">
                                        <th>Produce</th>
                                        <th>Category</th>
                                        <th>Price</th>
                                        <th>Inventory</th>
                                        <th class="text-end">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="prod" items="${products}">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-items-center gap-3">
                                                    <img src="${prod.imageUrl}" class="product-thumb" alt="">
                                                    <div>
                                                        <h6 class="fw-bold mb-0">${prod.productName}</h6>
                                                        <small class="text-muted text-truncate-2" style="max-width: 300px; display: block;">${prod.description}</small>
                                                    </div>
                                                </div>
                                            </td>
                                            <td><span class="badge bg-success bg-opacity-10 text-success px-3 py-2 rounded-pill">${prod.category}</span></td>
                                            <td class="fw-bold">₹${prod.price} / kg</td>
                                            <td class="fw-semibold">${prod.quantity} kg available</td>
                                            <td class="text-end">
                                                <div class="d-flex justify-content-end gap-2">
                                                    <button class="btn btn-outline-primary btn-sm rounded-3" 
                                                            data-bs-toggle="modal" data-bs-target="#editProductModal"
                                                            onclick="prefillEditModal(${prod.id}, '${fn:escapeXml(prod.productName)}', '${prod.category}', ${prod.price}, ${prod.quantity}, '${prod.imageUrl}', '${fn:escapeXml(prod.description)}')">
                                                        <i class="bi bi-pencil-square"></i> Edit
                                                    </button>
                                                    
                                                    <form action="product/delete" method="POST" onsubmit="return confirm('Are you sure you want to delete this listing?');" class="m-0">
                                                        <input type="hidden" name="productId" value="${prod.id}">
                                                        <button type="submit" class="btn btn-outline-danger btn-sm rounded-3"><i class="bi bi-trash3"></i> Delete</button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-5">
                            <i class="bi bi-patch-question text-muted" style="font-size: 3.5rem;"></i>
                            <h5 class="fw-bold mt-3">No Crops Listed Yet</h5>
                            <p class="text-muted">Get started by clicking the "Add New Harvest" button at the top-right!</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:if>

        <!-- 3. Received Orders Tab -->
        <c:if test="${activeTab == 'orders'}">
            <h4 class="fw-bold mb-4 text-success">Incoming Wholesale Purchase Orders</h4>
            
            <div class="row g-4">
                <c:choose>
                    <c:when test="${not empty orders}">
                        <c:forEach var="order" items="${orders}">
                            <div class="col-12">
                                <div class="card border-0 rounded-4 shadow-sm p-4 bg-white">
                                    <div class="row align-items-center g-3">
                                        <!-- Product ordered -->
                                        <div class="col-md-4">
                                            <div class="d-flex align-items-center gap-3">
                                                <img src="${order.product.imageUrl}" class="product-thumb" style="width: 60px; height: 60px;" alt="">
                                                <div>
                                                    <h6 class="fw-bold mb-1">${order.product.productName}</h6>
                                                    <p class="text-muted small mb-0">Purchased Qty: <strong>${order.quantity} kg</strong></p>
                                                    <span class="badge bg-success bg-opacity-10 text-success mt-1">Earned: ₹${order.totalPrice}</span>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Buyer info -->
                                        <div class="col-md-4">
                                            <div class="border-start ps-md-4">
                                                <span class="text-muted small fw-semibold">Retail Buyer</span>
                                                <h6 class="fw-bold mb-0 mt-1">${order.buyer.user.name}</h6>
                                                <small class="text-success small fw-semibold">${order.buyer.companyName}</small>
                                            </div>
                                        </div>

                                        <!-- Update status triggers -->
                                        <div class="col-md-4 text-md-end">
                                            <div class="d-inline-block text-start">
                                                <form action="order/status" method="POST" class="m-0 d-flex align-items-center gap-2">
                                                    <input type="hidden" name="orderId" value="${order.id}">
                                                    <label class="small fw-semibold text-muted text-nowrap">Shipment Status:</label>
                                                    <select class="form-select form-select-sm" name="status" onchange="this.form.submit();" style="border-radius: 8px;">
                                                        <option value="Pending" ${order.status == 'Pending' ? 'selected' : ''}>Pending</option>
                                                        <option value="Dispatched" ${order.status == 'Dispatched' ? 'selected' : ''}>Dispatched</option>
                                                        <option value="Delivered" ${order.status == 'Delivered' ? 'selected' : ''}>Delivered</option>
                                                        <option value="Cancelled" ${order.status == 'Cancelled' ? 'selected' : ''}>Cancelled</option>
                                                    </select>
                                                </form>
                                                <div class="mt-2 text-md-end text-center">
                                                    <c:choose>
                                                        <c:when test="${order.status == 'Pending'}">
                                                            <span class="badge bg-warning bg-opacity-10 text-warning rounded-pill px-3 py-1.5 text-center">Awaiting Shipment</span>
                                                        </c:when>
                                                        <c:when test="${order.status == 'Dispatched'}">
                                                            <span class="badge bg-primary bg-opacity-10 text-primary rounded-pill px-3 py-1.5 text-center">Dispatched (Transit)</span>
                                                        </c:when>
                                                        <c:when test="${order.status == 'Delivered'}">
                                                            <span class="badge bg-success bg-opacity-10 text-success rounded-pill px-3 py-1.5 text-center">Completed</span>
                                                        </c:when>
                                                        <c:when test="${order.status == 'Cancelled'}">
                                                            <span class="badge bg-danger bg-opacity-10 text-danger rounded-pill px-3 py-1.5 text-center">Cancelled</span>
                                                        </c:when>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="col-12 text-center py-5 bg-white rounded-4 shadow-sm">
                            <i class="bi bi-truck-flatbed text-muted" style="font-size: 4rem;"></i>
                            <h5 class="fw-bold mt-3">No Wholesale Orders Yet</h5>
                            <p class="text-muted">You will see incoming purchases and shipping schedules here once buyers place orders.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:if>

    </div>

    <!-- ADD PRODUCT MODAL -->
    <div class="modal fade" id="addProductModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-plus-circle me-2"></i>List New Harvest Item</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <form action="product/add" method="POST">
                    <div class="modal-body p-4">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Produce Name</label>
                            <input type="text" class="form-control" name="productName" placeholder="e.g. Organic Seedless Grapes" required>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Category</label>
                                <select class="form-select" name="category" required>
                                    <option value="Vegetables">Vegetables</option>
                                    <option value="Fruits">Fruits</option>
                                    <option value="Grains">Grains</option>
                                    <option value="Others">Others</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Price per kg (₹)</label>
                                <input type="number" step="0.01" class="form-control" name="price" placeholder="e.g. 80.00" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Available Stock (kg)</label>
                            <input type="number" class="form-control" name="quantity" placeholder="e.g. 200" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Image URL</label>
                            <input type="url" class="form-control" name="imageUrl" placeholder="https://unsplash.com/..." required>
                        </div>
                        <div class="mb-2">
                            <label class="form-label fw-semibold">Harvest Description</label>
                            <textarea class="form-control" name="description" rows="3" placeholder="Grown in manure, harvested yesterday, sweet flavor." required></textarea>
                        </div>
                    </div>
                    <div class="modal-footer border-0 p-4 pt-0">
                        <button type="button" class="btn btn-outline-secondary px-4 rounded-pill" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-success px-4 rounded-pill">Publish Listing</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- EDIT PRODUCT MODAL -->
    <div class="modal fade" id="editProductModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header bg-primary">
                    <h5 class="modal-title"><i class="bi bi-pencil-square me-2"></i>Edit Harvest Listing</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <form action="product/update" method="POST">
                    <input type="hidden" id="edit_id" name="productId">
                    <div class="modal-body p-4">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Produce Name</label>
                            <input type="text" class="form-control" id="edit_name" name="productName" required>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Category</label>
                                <select class="form-select" id="edit_category" name="category" required>
                                    <option value="Vegetables">Vegetables</option>
                                    <option value="Fruits">Fruits</option>
                                    <option value="Grains">Grains</option>
                                    <option value="Others">Others</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Price per kg (₹)</label>
                                <input type="number" step="0.01" class="form-control" id="edit_price" name="price" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Available Stock (kg)</label>
                            <input type="number" class="form-control" id="edit_quantity" name="quantity" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Image URL</label>
                            <input type="url" class="form-control" id="edit_imageUrl" name="imageUrl" required>
                        </div>
                        <div class="mb-2">
                            <label class="form-label fw-semibold">Harvest Description</label>
                            <textarea class="form-control" id="edit_description" name="description" rows="3" required></textarea>
                        </div>
                    </div>
                    <div class="modal-footer border-0 p-4 pt-0">
                        <button type="button" class="btn btn-outline-secondary px-4 rounded-pill" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-success px-4 rounded-pill">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- JS helper to pre-fill Edit Modal values -->
    <script>
        function prefillEditModal(id, name, category, price, quantity, imageUrl, description) {
            document.getElementById('edit_id').value = id;
            document.getElementById('edit_name').value = name;
            document.getElementById('edit_category').value = category;
            document.getElementById('edit_price').value = price;
            document.getElementById('edit_quantity').value = quantity;
            document.getElementById('edit_imageUrl').value = imageUrl;
            document.getElementById('edit_description').value = description;
        }
    </script>
</body>
</html>
