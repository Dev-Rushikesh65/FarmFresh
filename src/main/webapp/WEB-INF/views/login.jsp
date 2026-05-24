<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Farm Fresh • Access Portal</title>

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
            --accent: #81C784;
            --dark: #123C15;
            --bg: #F1FAF1;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #E8F5E9 0%, #C8E6C9 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
            color: #333;
        }

        .auth-card {
            border: none;
            border-radius: 30px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(15, 61, 26, 0.15);
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            width: 100%;
            max-width: 550px;
            transition: 0.3s;
        }

        .card-header-custom {
            background: linear-gradient(135deg, var(--primary) 0%, var(--dark) 100%);
            padding: 40px 30px;
            text-align: center;
            color: white;
        }

        .card-header-custom h2 {
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            margin-bottom: 5px;
            font-size: 2.2rem;
        }

        .nav-tabs {
            border-bottom: none;
            justify-content: center;
            margin-bottom: 30px;
            gap: 15px;
        }

        .nav-tabs .nav-link {
            border: none;
            color: #666;
            font-weight: 600;
            padding: 10px 25px;
            border-radius: 30px;
            background: #F0F4F1;
            transition: 0.3s;
        }

        .nav-tabs .nav-link.active {
            background: var(--primary) !important;
            color: white !important;
            box-shadow: 0 4px 15px rgba(27, 94, 32, 0.3);
        }

        .form-control, .form-select {
            border-radius: 12px;
            padding: 12px 18px;
            border: 2px solid #E0E6E1;
            background-color: #FAFCFA;
            font-size: 15px;
            transition: all 0.3s ease;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--secondary);
            box-shadow: 0 0 0 4px rgba(67, 160, 71, 0.15);
            background-color: white;
        }

        .form-label {
            font-weight: 600;
            color: var(--dark);
            font-size: 14px;
            margin-bottom: 8px;
        }

        .btn-auth {
            background: linear-gradient(135deg, var(--secondary) 0%, var(--primary) 100%);
            border: none;
            border-radius: 12px;
            color: white;
            font-weight: 600;
            padding: 14px;
            font-size: 16px;
            transition: 0.3s;
            box-shadow: 0 4px 15px rgba(27, 94, 32, 0.2);
        }

        .btn-auth:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(27, 94, 32, 0.3);
            background: linear-gradient(135deg, var(--primary) 0%, var(--dark) 100%);
        }

        .role-btn-group {
            display: flex;
            gap: 15px;
            margin-bottom: 25px;
        }

        .role-btn {
            flex: 1;
            padding: 12px;
            border-radius: 12px;
            border: 2px solid #E0E6E1;
            background: #FAFCFA;
            font-weight: 600;
            color: #555;
            cursor: pointer;
            text-align: center;
            transition: 0.3s;
        }

        .role-btn.active {
            border-color: var(--secondary);
            background: rgba(67, 160, 71, 0.08);
            color: var(--primary);
        }

        .back-home {
            text-align: center;
            margin-top: 25px;
        }

        .back-home a {
            color: var(--secondary);
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
        }

        .back-home a:hover {
            color: var(--primary);
        }
    </style>
</head>
<body>

    <div class="auth-card">
        <div class="card-header-custom">
            <h2>🌾 Farm Fresh</h2>
            <p class="mb-0 opacity-75">Your direct connection to premium harvest fields</p>
        </div>

        <div class="card-body p-4 p-md-5">
            <!-- Tabs -->
            <ul class="nav nav-tabs" id="authTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link ${param.tab != 'signup' ? 'active' : ''}" id="login-tab" data-bs-toggle="tab" data-bs-target="#login-pane" type="button" role="tab">Sign In</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link ${param.tab == 'signup' ? 'active' : ''}" id="signup-tab" data-bs-toggle="tab" data-bs-target="#signup-pane" type="button" role="tab">Register</button>
                </li>
            </ul>

            <!-- Status Alerts -->
            <c:if test="${param.error == 'true'}">
                <div class="alert alert-danger alert-dismissible fade show rounded-3 mb-4" role="alert">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i> Invalid email or password.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${param.regSuccess == 'true'}">
                <div class="alert alert-success alert-dismissible fade show rounded-3 mb-4" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i> Registration successful! Please Sign In.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${param.regError == 'emailExists'}">
                <div class="alert alert-warning alert-dismissible fade show rounded-3 mb-4" role="alert">
                    <i class="bi bi-info-circle-fill me-2"></i> Email already registered. Please Sign In.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${param.regError == 'true'}">
                <div class="alert alert-danger alert-dismissible fade show rounded-3 mb-4" role="alert">
                    <i class="bi bi-x-circle-fill me-2"></i> Registration failed. Please try again.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="tab-content" id="authTabContent">
                <!-- Login Panel -->
                <div class="tab-pane fade ${param.tab != 'signup' ? 'show active' : ''}" id="login-pane" role="tabpanel">
                    <form action="${pageContext.request.contextPath}/login" method="POST">
                        <div class="mb-4">
                            <label for="loginEmail" class="form-label">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text bg-transparent border-end-0 border-2"><i class="bi bi-envelope text-muted"></i></span>
                                <input type="email" class="form-control border-start-0 border-2" id="loginEmail" name="email" placeholder="name@domain.com" required>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label for="loginPassword" class="form-label">Password</label>
                            <div class="input-group">
                                <span class="input-group-text bg-transparent border-end-0 border-2"><i class="bi bi-lock text-muted"></i></span>
                                <input type="password" class="form-control border-start-0 border-2" id="loginPassword" name="password" placeholder="••••••••" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-auth w-100 mt-2">Sign In to Dashboard</button>
                    </form>
                </div>

                <!-- Registration Panel -->
                <div class="tab-pane fade ${param.tab == 'signup' ? 'show active' : ''}" id="signup-pane" role="tabpanel">
                    <!-- Dynamic Role Selector -->
                    <label class="form-label d-block text-center mb-3">Choose Your Portal Type</label>
                    <div class="role-btn-group">
                        <div class="role-btn ${param.role != 'farmer' ? 'active' : ''}" id="selectBuyer" onclick="setRole('buyer')">
                            <i class="bi bi-cart3 me-1"></i> Retail Buyer
                        </div>
                        <div class="role-btn ${param.role == 'farmer' ? 'active' : ''}" id="selectFarmer" onclick="setRole('farmer')">
                            <i class="bi bi-flower1 me-1"></i> Harvest Farmer
                        </div>
                    </div>

                    <!-- Buyer Registration Form -->
                    <form id="formBuyer" action="${pageContext.request.contextPath}/register/buyer" method="POST" style="${param.role != 'farmer' ? '' : 'display:none;'}">
                        <div class="mb-3">
                            <label for="buyerName" class="form-label">Full Name</label>
                            <input type="text" class="form-control border-2" id="buyerName" name="name" placeholder="John Doe" required ${param.role != 'farmer' ? '' : 'disabled'}>
                        </div>
                        <div class="mb-3">
                            <label for="buyerEmail" class="form-label">Email Address</label>
                            <input type="email" class="form-control border-2" id="buyerEmail" name="email" placeholder="john@company.com" required ${param.role != 'farmer' ? '' : 'disabled'}>
                        </div>
                        <div class="mb-3">
                            <label for="buyerPassword" class="form-label">Password</label>
                            <input type="password" class="form-control border-2" id="buyerPassword" name="password" placeholder="Min 6 characters" minlength="6" required ${param.role != 'farmer' ? '' : 'disabled'}>
                        </div>
                        <div class="mb-4">
                            <label for="companyName" class="form-label">Company / Shop Name</label>
                            <input type="text" class="form-control border-2" id="companyName" name="companyName" placeholder="Freshmart Grocers Ltd." required ${param.role != 'farmer' ? '' : 'disabled'}>
                        </div>
                        <button type="submit" class="btn btn-auth w-100">Create Buyer Account</button>
                    </form>

                    <!-- Farmer Registration Form -->
                    <form id="formFarmer" action="${pageContext.request.contextPath}/register/farmer" method="POST" style="${param.role == 'farmer' ? '' : 'display:none;'}">
                        <div class="mb-3">
                            <label for="farmerName" class="form-label">Full Name</label>
                            <input type="text" class="form-control border-2" id="farmerName" name="name" placeholder="Ramesh Patel" required ${param.role == 'farmer' ? '' : 'disabled'}>
                        </div>
                        <div class="mb-3">
                            <label for="farmerEmail" class="form-label">Email Address</label>
                            <input type="email" class="form-control border-2" id="farmerEmail" name="email" placeholder="ramesh@patelfarms.com" required ${param.role == 'farmer' ? '' : 'disabled'}>
                        </div>
                        <div class="mb-3">
                            <label for="farmerPassword" class="form-label">Password</label>
                            <input type="password" class="form-control border-2" id="farmerPassword" name="password" placeholder="Min 6 characters" minlength="6" required ${param.role == 'farmer' ? '' : 'disabled'}>
                        </div>
                        <div class="mb-3">
                            <label for="farmName" class="form-label">Farm / Orchard Name</label>
                            <input type="text" class="form-control border-2" id="farmName" name="farmName" placeholder="Patel Organic Farms" required ${param.role == 'farmer' ? '' : 'disabled'}>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="location" class="form-label">Location (State/City)</label>
                                <input type="text" class="form-control border-2" id="location" name="location" placeholder="Anand, Gujarat" required ${param.role == 'farmer' ? '' : 'disabled'}>
                            </div>
                            <div class="col-md-6 mb-4">
                                <label for="experience" class="form-label">Farming Experience</label>
                                <select class="form-select border-2" id="experience" name="experience" required ${param.role == 'farmer' ? '' : 'disabled'}>
                                    <option value="1-3 Years">1-3 Years</option>
                                    <option value="3-5 Years">3-5 Years</option>
                                    <option value="5-10 Years">5-10 Years</option>
                                    <option value="10+ Years" selected>10+ Years</option>
                                </select>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-auth w-100">Create Farmer Account</button>
                    </form>
                </div>
            </div>

            <!-- Return Home -->
            <div class="back-home">
                <a href="${pageContext.request.contextPath}/"><i class="bi bi-arrow-left me-1"></i> Back to Homepage</a>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Role toggling JS -->
    <script>
        function setRole(role) {
            const selectBuyer = document.getElementById('selectBuyer');
            const selectFarmer = document.getElementById('selectFarmer');
            const formBuyer = document.getElementById('formBuyer');
            const formFarmer = document.getElementById('formFarmer');

            // Find all inputs in both forms
            const buyerInputs = formBuyer.querySelectorAll('input, select');
            const farmerInputs = formFarmer.querySelectorAll('input, select');

            if (role === 'buyer') {
                selectBuyer.classList.add('active');
                selectFarmer.classList.remove('active');
                
                formBuyer.style.display = 'block';
                formFarmer.style.display = 'none';

                // Enable/Disable inputs to prevent invalid submissions
                buyerInputs.forEach(el => el.removeAttribute('disabled'));
                farmerInputs.forEach(el => el.setAttribute('disabled', 'true'));
            } else {
                selectFarmer.classList.add('active');
                selectBuyer.classList.remove('active');

                formFarmer.style.display = 'block';
                formBuyer.style.display = 'none';

                // Enable/Disable inputs to prevent invalid submissions
                farmerInputs.forEach(el => el.removeAttribute('disabled'));
                buyerInputs.forEach(el => el.setAttribute('disabled', 'true'));
            }
        }
    </script>
</body>
</html>
