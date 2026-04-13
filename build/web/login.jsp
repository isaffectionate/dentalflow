<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/izitoast@1.4.0/dist/css/iziToast.min.css">

        <style>
            /* --- STYLE DENTALFLOW (Tampilan Tetap) --- */
            :root {
                --primary-teal: #3aafa9;
                --primary-teal-hover: #2b8c86;
                --dark-overlay: rgba(0, 0, 0, 0.5);
            }

            body {
                font-family: 'Poppins', sans-serif;
                background: url('https://images.unsplash.com/photo-1629909613654-28e377c37b09?q=80&w=2068&auto=format&fit=crop');
                background-size: cover;
                background-position: center;
                background-attachment: fixed;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }

            .bg-overlay {
                background-color: var(--dark-overlay);
                flex: 1;
                display: flex;
                flex-direction: column;
            }

            /* Navbar */
            .navbar {
                background: white !important;
                padding: 15px 40px; 
                position: relative;
                height: 80px;
            }
            
            .nav-link {
                font-size: 14px;
                color: #666 !important;
                margin-left: 15px;
            }

            /* Card Container */
            .auth-container {
                flex: 1;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 20px;
            }

            .auth-card {
                background: white;
                border-radius: 15px;
                padding: 40px;
                width: 100%;
                max-width: 450px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            }

            .auth-title {
                font-weight: 600;
                color: #333;
                text-align: center;
                margin-bottom: 5px;
            }
            .auth-subtitle {
                color: #666;
                font-size: 14px;
                text-align: center;
                margin-bottom: 30px;
            }

            /* Form Elements */
            .form-label {
                font-size: 13px;
                font-weight: 600;
                margin-bottom: 5px;
                color: #444;
            }
            .form-control {
                border-radius: 8px;
                padding: 12px;
                border: 1px solid #ddd;
                font-size: 14px;
                font-family: 'Poppins', sans-serif !important;
            }
            .form-control:focus {
                border-color: var(--primary-teal);
                box-shadow: 0 0 0 0.2rem rgba(58, 175, 169, 0.25);
            }

            /* Tombol Teal DentalFlow */
            .btn-teal {
                background-color: var(--primary-teal);
                color: white;
                font-weight: 500;
                padding: 12px;
                border-radius: 8px;
                border: none;
                transition: all 0.3s;
                width: 100%;
            }
            .btn-teal:hover, .btn-teal:disabled {
                background-color: var(--primary-teal-hover);
                color: white;
            }

            /* Utilities */
            .forgot-link {
                font-size: 12px;
                color: var(--primary-teal);
                text-decoration: none;
            }
            .remember-me {
                font-size: 13px;
                color: #666;
            }
            .auth-footer {
                text-align: center;
                margin-top: 20px;
                font-size: 13px;
                color: #666;
            }
            .auth-link {
                color: var(--primary-teal);
                text-decoration: none;
                font-weight: 500;
            }
            .input-group-text {
                background: transparent;
                border-left: none;
                cursor: pointer;
            }
            #togglePassword {
                border-left: none;
                border-color: #ddd;
            }
        </style>
    </head>
    <body>

        <div class="bg-overlay">
            <nav class="navbar navbar-expand bg-white">
                <div class="container-fluid">
                    <a href="index.jsp" class="brand-logo">
                        <img src="asset/images/logo.png" alt="Logo DentalFlow" style="height: 36px; width: auto;">
                    </a>
                    <div class="navbar-nav ms-auto d-none d-sm-flex">
                        <a class="nav-link" href="#">Contact</a>
                        <a class="nav-link" href="#">About</a>
                        <a class="nav-link" href="#">Terms</a>
                        <a class="nav-link" href="#">Help</a>
                    </div>
                </div>
            </nav>

            <div class="auth-container">
                <div class="auth-card">
                    <h2 class="auth-title">Login</h2>
                    <p class="auth-subtitle">Access your health records and appointments</p>

                    <form action="LoginServlet" method="post" id="loginForm">

                        <div class="mb-3">
                            <label for="email" class="form-label">Email Address</label>
                            <input type="email" class="form-control" id="email" name="email" 
                                   placeholder="name@example.com" required 
                                   value="${param.email}">
                        </div>

                        <div class="mb-3">
                            <label for="password" class="form-label">Password</label>
                            <div class="input-group">
                                <input type="password" class="form-control border-end-0" id="password" name="password" 
                                       placeholder="Enter your password" required>
                                <span class="input-group-text bg-white border-start-0" id="togglePassword">
                                    <i class="bi bi-eye-slash" id="eyeIcon"></i>
                                </span>
                            </div>
                        </div>

                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="rememberMe" name="rememberMe">
                                <label class="form-check-label remember-me" for="rememberMe">
                                    Remember Me
                                </label>
                            </div>
                            <a href="forgot-password.jsp" class="forgot-link">Forgot Password?</a>
                        </div>

                        <button type="submit" class="btn btn-teal" id="loginBtn">
                            <span class="spinner-border spinner-border-sm d-none" role="status" aria-hidden="true"></span>
                            Login
                        </button>

                        <div class="auth-footer">
                            Not registered yet? <a href="register.jsp" class="auth-link">Sign Up</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/izitoast@1.4.0/dist/js/iziToast.min.js"></script>

        <script>
            // 1. Toggle password visibility
            document.getElementById('togglePassword').addEventListener('click', function() {
                const passwordField = document.getElementById('password');
                const eyeIcon = document.getElementById('eyeIcon');
                
                if (passwordField.type === 'password') {
                    passwordField.type = 'text';
                    eyeIcon.classList.replace('bi-eye-slash', 'bi-eye');
                } else {
                    passwordField.type = 'password';
                    eyeIcon.classList.replace('bi-eye', 'bi-eye-slash');
                }
            });

            // 2. Form submission with loading state
            document.getElementById('loginForm').addEventListener('submit', function() {
                const submitBtn = document.getElementById('loginBtn');
                const spinner = submitBtn.querySelector('.spinner-border');
                
                submitBtn.disabled = true;
                spinner.classList.remove('d-none');
                submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> Authenticating...';
            });

            // 3. Load remembered email from cookie
            window.addEventListener('load', function() {
                const cookies = document.cookie.split(';');
                for (let cookie of cookies) {
                    const [name, value] = cookie.trim().split('=');
                    if (name === 'remembered_email') {
                        document.getElementById('email').value = decodeURIComponent(value);
                        document.getElementById('rememberMe').checked = true;
                        break;
                    }
                }
            });

            // 4. Show toast notifications from Servlet Attributes
            <% if (request.getAttribute("toastType") != null) { %>
                iziToast.<%= request.getAttribute("toastType") %>({
                    title: '<%= request.getAttribute("toastTitle") %>',
                    message: '<%= request.getAttribute("toastMessage") %>',
                    position: 'topRight',
                    timeout: 5000
                });
            <% } %>

            // 5. Show success/warning message from URL parameter
            const urlParams = new URLSearchParams(window.location.search);
            const message = urlParams.get('message');
            
            if (message === 'logout_success') {
                iziToast.success({
                    title: 'Logout Success',
                    message: 'You have successfully logged out.',
                    position: 'topRight',
                    timeout: 3000
                });
            } else if (message === 'registration_success') {
                iziToast.success({
                    title: 'Registration Success',
                    message: 'Account created! Please login.',
                    position: 'topRight',
                    timeout: 5000
                });
            } else if (message === 'not_logged_in') {
                iziToast.warning({
                    title: 'Warning!',
                    message: 'You must login first to access that page.',
                    position: 'topRight',
                    timeout: 5000
                });
            }
        </script>
    </body>
</html>