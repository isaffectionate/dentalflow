<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sign Up</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/izitoast@1.4.0/dist/css/iziToast.min.css">

        <style>
            /* --- CUSTOM STYLES SESUAI GAMBAR DENTALFLOW --- */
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

            .navbar {
                background: white !important;
                padding: 15px 40px;
                position: relative;
                height: 80px;
            }
            .brand-logo {
                text-decoration: none;
                display: flex;
                align-items: center;
                gap: 8px;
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
                max-width: 500px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            }

            .auth-title {
                font-weight: 600;
                color: #333; /* Mengganti #19406E ke #333 agar lebih umum */
                text-align: center;
                margin-bottom: 5px;
            }
            .auth-subtitle {
                color: #666;
                font-size: 14px;
                text-align: center;
                margin-bottom: 30px;
            }

            /* Form Inputs */
            .form-label {
                font-size: 13px;
                font-weight: 600;
                margin-bottom: 5px;
                color: #444;
            }
            .form-control, .form-select {
                border-radius: 8px;
                padding: 12px;
                border: 1px solid #ddd;
                font-size: 14px;
                font-family: 'Poppins', sans-serif !important; /* Paksa font */
            }
            .form-control:focus, .form-select:focus {
                border-color: var(--primary-teal);
                box-shadow: 0 0 0 0.2rem rgba(58, 175, 169, 0.25);
            }

            /* Button */
            .btn-teal {
                background-color: var(--primary-teal);
                color: white;
                font-weight: 500;
                padding: 12px;
                border-radius: 8px;
                border: none;
                transition: all 0.3s;
            }
            .btn-teal:hover, .btn-teal:disabled {
                background-color: var(--primary-teal-hover);
                color: white;
            }

            /* Helper Texts */
            .form-text {
                font-size: 11px;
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

            /* Icon & Password Toggle adjustment */
            .input-group-text, .toggle-password {
                background: transparent;
                border-left: none;
                cursor: pointer;
            }
            .input-group-text { border-color: #ddd; }
            .toggle-password { 
                position: absolute; right: 10px; top: 50%; transform: translateY(-50%); 
                z-index: 5;
            }
            .progress-bar { background-color: var(--primary-teal) !important; }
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
                    <h2 class="auth-title" style="color: #19406E">Sign Up</h2>
                    <p class="auth-subtitle">Access your health records and appointments</p>

                    <form action="RegisterServlet" method="post" id="registerForm">

                        <div class="mb-3">
                            <label for="fullName" class="form-label">Full Name</label>
                            <input type="text" class="form-control" id="fullName" name="fullName" 
                                   placeholder="Enter your full name" required 
                                   value="${param.fullName}" maxlength="100">
                        </div>

                        <div class="mb-3">
                            <label for="email" class="form-label">Email Address</label>
                            <input type="email" class="form-control" id="email" name="email" 
                                   placeholder="name@example.com" required 
                                   value="${param.email}" maxlength="100">
                            <div id="emailHelp" class="form-text mt-1"></div>
                        </div>
                        
                        <div class="mb-3">
                            <label for="phone" class="form-label">Phone Number</label>
                            <input type="tel" class="form-control" id="phone" name="phone" 
                                   placeholder="08xxxxxxxxxx" required 
                                   value="${param.phone}" maxlength="15">
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="dob" class="form-label">Date of Birth</label>
                                <div class="input-group">
                                    <input type="date" class="form-control" id="dob" name="dob" required value="${param.dob}" style="font-family: 'Poppins', sans-serif;">
                                    <span class="input-group-text bg-white border-start-0"><i class="bi bi-calendar"></i></span>
                                </div>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="gender" class="form-label">Jenis Kelamin</label>
                                <select class="form-select" id="gender" name="gender" required style="font-family: 'Poppins', sans-serif;">
                                    <option value="" selected disabled style="color: #999;">Pilih</option>
                                    <option value="Laki-laki" style="color: #2c3e50;" ${param.gender == 'Laki-laki' ? 'selected' : ''}>Laki-laki</option>
                                    <option value="Perempuan" style="color: #2c3e50;" ${param.gender == 'Perempuan' ? 'selected' : ''}>Perempuan</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="password" class="form-label">Password</label>
                            <div class="position-relative">
                                <input type="password" class="form-control" id="password" name="password" 
                                       placeholder="Create a password" required minlength="8">
                                <button type="button" class="btn btn-outline-secondary toggle-password" 
                                        id="togglePassword" style="border: none;">
                                    <i class="bi bi-eye-slash" id="eyeIcon"></i>
                                </button>
                            </div>
                            <div class="form-text">
                                Password harus minimal 8 karakter, mengandung huruf besar, huruf kecil, angka, dan karakter khusus.
                            </div>
                            <div class="password-strength mt-2">
                                <div class="progress" style="height: 4px;">
                                    <div class="progress-bar" id="passwordStrength" role="progressbar" style="width: 0%"></div>
                                </div>
                                <small id="passwordStrengthText" class="text-muted" style="font-size: 10px;"></small>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label for="confirmPassword" class="form-label">Confirm Password</label>
                            <div class="position-relative">
                                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" 
                                       placeholder="Confirm your password" required>
                                <button type="button" class="btn btn-outline-secondary toggle-password" 
                                        id="toggleConfirmPassword" style="border: none;">
                                    <i class="bi bi-eye-slash" id="eyeIconConfirm"></i>
                                </button>
                            </div>
                            <div id="passwordMatch" class="form-text mt-1"></div>
                        </div>
                        
                        <div class="mb-4">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="agreeTerms" required>
                                <label class="form-check-label form-text" for="agreeTerms" style="font-size: 13px;">
                                    Saya setuju dengan <a href="terms.jsp" target="_blank" class="auth-link">Syarat dan Ketentuan</a> 
                                    serta <a href="privacy.jsp" target="_blank" class="auth-link">Kebijakan Privasi</a>
                                </label>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-teal w-100" id="registerBtn" disabled>
                            <span class="spinner-border spinner-border-sm d-none" role="status" aria-hidden="true"></span>
                            Register
                        </button>

                        <div class="auth-footer">
                            Already have an account? <a href="login.jsp" class="auth-link">Sign In</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/izitoast@1.4.0/dist/js/iziToast.min.js"></script>

        <script>
            // 1. Toggle password visibility
            function setupToggle(toggleId, fieldId, iconId) {
                document.getElementById(toggleId).addEventListener('click', function () {
                    const field = document.getElementById(fieldId);
                    const icon = document.getElementById(iconId);
                    
                    if (field.type === 'password') {
                        field.type = 'text';
                        icon.classList.replace('bi-eye-slash', 'bi-eye');
                    } else {
                        field.type = 'password';
                        icon.classList.replace('bi-eye', 'bi-eye-slash');
                    }
                });
            }
            setupToggle('togglePassword', 'password', 'eyeIcon');
            setupToggle('toggleConfirmPassword', 'confirmPassword', 'eyeIconConfirm');

            // 2. Validasi Real-time Email
            document.getElementById('email').addEventListener('input', function () {
                const email = this.value;
                const emailHelp = document.getElementById('emailHelp');
                const emailInput = document.getElementById('email');

                const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

                if (email === "") {
                    emailHelp.textContent = "";
                    emailInput.classList.remove('is-invalid', 'is-valid');
                } else if (emailRegex.test(email)) {
                    emailHelp.innerHTML = '<i class="bi bi-check-circle text-success me-1"></i>Email valid';
                    emailHelp.className = 'form-text text-success';
                    emailInput.classList.remove('is-invalid');
                    emailInput.classList.add('is-valid');
                } else {
                    emailHelp.innerHTML = '<i class="bi bi-exclamation-circle text-danger me-1"></i>Format email salah (contoh: user@domain.com)';
                    emailHelp.className = 'form-text text-danger';
                    emailInput.classList.remove('is-valid');
                    emailInput.classList.add('is-invalid');
                }
                checkFormValidity();
            });

            // 3. Validasi Password Strength (Mugiwara Logic)
            document.getElementById('password').addEventListener('input', function () {
                const password = this.value;
                const strengthBar = document.getElementById('passwordStrength');
                const strengthText = document.getElementById('passwordStrengthText');

                let strength = 0;
                let feedback = [];

                if (password.length >= 8) strength += 20;
                else feedback.push('minimal 8 karakter');

                if (/[a-z]/.test(password)) strength += 20;
                else feedback.push('huruf kecil');

                if (/[A-Z]/.test(password)) strength += 20;
                else feedback.push('huruf besar');

                if (/[0-9]/.test(password)) strength += 20;
                else feedback.push('angka');

                if (/[^A-Za-z0-9]/.test(password)) strength += 20;
                else feedback.push('karakter khusus');

                strengthBar.style.width = strength + '%';

                if (strength < 40) {
                    strengthBar.className = 'progress-bar bg-danger';
                    strengthText.textContent = 'Lemah - Perlu: ' + feedback.join(', ');
                    strengthText.className = 'text-danger';
                } else if (strength < 80) {
                    strengthBar.className = 'progress-bar bg-warning';
                    strengthText.textContent = 'Sedang - Perlu: ' + feedback.join(', ');
                    strengthText.className = 'text-warning';
                } else {
                    strengthBar.className = 'progress-bar'; // Gunakan teal
                    strengthBar.style.backgroundColor = '#3aafa9';
                    strengthText.textContent = 'Kuat';
                    strengthText.className = 'text-success';
                }
                checkFormValidity();
            });

            // 4. Validasi Password Match (Mugiwara Logic)
            document.getElementById('confirmPassword').addEventListener('input', function () {
                const password = document.getElementById('password').value;
                const confirmPassword = this.value;
                const matchDiv = document.getElementById('passwordMatch');

                if (confirmPassword === '') {
                    matchDiv.textContent = '';
                } else if (password === confirmPassword) {
                    matchDiv.innerHTML = '<i class="bi bi-check-circle text-success me-1"></i>Password cocok';
                    matchDiv.className = 'form-text text-success';
                } else {
                    matchDiv.innerHTML = '<i class="bi bi-x-circle text-danger me-1"></i>Password tidak cocok';
                    matchDiv.className = 'form-text text-danger';
                }
                checkFormValidity();
            });

            // Listener input lain (termasuk DOB, Phone, Gender)
            ['fullName', 'email', 'phone', 'dob', 'gender'].forEach(id => {
                const element = document.getElementById(id);
                if (element) {
                    element.addEventListener('input', checkFormValidity);
                    element.addEventListener('change', checkFormValidity);
                }
            });
            
            // Checkbox listener
            document.getElementById('agreeTerms').addEventListener('change', checkFormValidity);

            // 5. Cek Validasi Keseluruhan untuk Enable Button
            function checkFormValidity() {
                const fullName = document.getElementById('fullName').value.trim();
                const email = document.getElementById('email').value.trim();
                const phone = document.getElementById('phone').value.trim();
                const dob = document.getElementById('dob').value;
                const gender = document.getElementById('gender').value;
                const password = document.getElementById('password').value;
                const confirmPassword = document.getElementById('confirmPassword').value;
                const agreeTerms = document.getElementById('agreeTerms').checked;
                const registerBtn = document.getElementById('registerBtn');

                // Regex
                const strongRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z\d]).{8,}$/;
                const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

                // Cek semua kondisi
                const isPasswordStrong = strongRegex.test(password);
                const isPasswordMatch = password === confirmPassword && confirmPassword !== '';
                const isEmailValid = emailRegex.test(email);
                
                // Tambahan cek untuk field DentalFlow
                const isFullNameValid = fullName !== '';
                const isPhoneValid = phone.length >= 8; // Minimal 8 digit
                const isDobValid = dob !== '';
                const isGenderValid = gender !== ''; 

                // Kondisi akhir untuk mengaktifkan tombol
                const allValid = isFullNameValid && isEmailValid && isPhoneValid && isDobValid && isGenderValid && isPasswordStrong && isPasswordMatch && agreeTerms;

                if (allValid) {
                    registerBtn.disabled = false;
                } else {
                    registerBtn.disabled = true;
                }
            }
            
            // Call checkFormValidity on page load to set initial button state
            document.addEventListener('DOMContentLoaded', checkFormValidity);

            document.getElementById('registerForm').addEventListener('submit', function () {
                const submitBtn = document.getElementById('registerBtn');
                const spinner = submitBtn.querySelector('.spinner-border');

                submitBtn.disabled = true;
                spinner.classList.remove('d-none');
                submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> Memproses...';
            });

            <% if (request.getAttribute("toastType") != null) { %>
                iziToast.<%= request.getAttribute("toastType") %>({
                    title: '<%= request.getAttribute("toastTitle") %>',
                    message: '<%= request.getAttribute("toastMessage") %>',
                    position: 'topRight',
                    timeout: 5000
                });

                <% if (request.getAttribute("registrationSuccess") != null) { %>
                    setTimeout(function() {
                        window.location.href = 'login.jsp?message=registration_success&email=<%= request.getAttribute("registeredEmail") %>';
                    }, 2000);
                <% } %>
            <% } %>
        </script>
    </body>
</html>