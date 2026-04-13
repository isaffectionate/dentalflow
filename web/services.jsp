<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Our Services - DentalFlow</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

        <style>
            :root {
                --primary-teal: #3aafa9;
                --primary-teal-hover: #2b8c86;
                --custom-teal: #35A29F; /* Warna kustom tombol */
                --dark-teal: #1a4a4a;
                --light-bg: #f9fbfb;
                --text-grey: #666;
                --secondary-blue: #1abc9c;
            }

            body {
                font-family: 'Poppins', sans-serif;
                background-color: var(--light-bg);
                padding-top: 60px; /* Offset untuk fixed header */
            }

            /* --- HEADER STYLES --- */
            .navbar-dental {
                background-color: white;
                padding: 15px 40px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.05);
                border-bottom: 1px solid #eee;
                position: fixed;
                top: 0;
                width: 100%;
                z-index: 1050;
            }
            .logo-dental {
                height: 35px;
                width: auto;
            }
            .nav-center {
                display: flex;
                gap: 40px;
                margin-left: 50px;
            }
            .nav-item-dental {
                text-decoration: none;
                color: #666;
                font-weight: 500;
                font-size: 15px;
                position: relative;
                padding-bottom: 5px;
                transition: color 0.3s;
            }
            .nav-item-dental:hover {
                color: var(--primary-teal);
            }
            .nav-item-dental.active {
                color: var(--primary-teal);
            }
            .nav-item-dental.active::after {
                content: '';
                position: absolute;
                width: 100%;
                height: 3px;
                background-color: var(--primary-teal);
                bottom: -15px;
                left: 0;
                border-top-left-radius: 3px;
                border-top-right-radius: 3px;
            }
            .icon-action {
                font-size: 22px;
                color: #666;
                cursor: pointer;
                transition: color 0.3s;
            }
            .icon-action:hover {
                color: var(--primary-teal);
            }
            .profile-avatar {
                width: 35px;
                height: 35px;
                border-radius: 50%;
                object-fit: cover;
                border: 1px solid #ddd;
            }

            /* Tombol Solid (Daftar) */
            .btn-teal {
                background-color: var(--custom-teal);
                color: white;
            }
            .btn-teal:hover {
                background-color: var(--primary-teal-hover);
            }

            /* Tombol Outline (Masuk) */
            .btn-outline-teal {
                --bs-btn-color: var(--custom-teal);
                --bs-btn-border-color: var(--custom-teal);
                --bs-btn-hover-color: #fff;
                --bs-btn-hover-bg: var(--custom-teal);
                --bs-btn-hover-border-color: var(--custom-teal);
                --bs-btn-active-bg: var(--primary-teal-hover);
                --bs-btn-active-border-color: var(--primary-teal-hover);
                --bs-btn-disabled-color: var(--custom-teal);
                --bs-btn-disabled-border-color: var(--custom-teal);
            }

            /* --- 1. BANNER HEADER LAYANAN --- */
            .service-banner {
                background-color: var(--dark-teal);
                color: white;
                padding: 80px 0 40px 0;
                text-align: center;
            }
            .service-banner h1 {
                font-weight: 600;
                margin-bottom: 20px;
            }
            .service-banner p {
                max-width: 900px;
                margin: 0 auto;
                font-size: 15px;
                line-height: 1.7;
                opacity: 0.9;
                margin-bottom: 30px;
            }

            /* --- 2. FILTER TABS (Tombol-tombol Kecil) --- */
            .service-nav-pills {
                display: flex;
                justify-content: center;
                flex-wrap: wrap;
                margin-bottom: 50px;
            }
            .service-nav-pills .nav-link {
                background-color: rgba(255, 255, 255, 0.1);
                color: white;
                border: 1px solid rgba(255, 255, 255, 0.3);
                border-radius: 50px;
                padding: 8px 18px;
                margin: 5px;
                font-size: 13px;
                font-weight: 500;
                transition: all 0.3s;
            }
            .service-nav-pills .nav-link.active,
            .service-nav-pills .nav-link:hover {
                background-color: white;
                color: var(--dark-teal);
                border-color: white;
                box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            }

            /* --- 3. DETAIL LAYANAN (Kiri-Kanan) --- */
            .service-detail-item {
                background: white;
                border-radius: 10px;
                padding: 25px;
                margin-bottom: 30px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.05);
                display: flex;
                align-items: stretch;
            }

            /* Kolom Kiri: Gambar Placeholder */
            .service-image-placeholder {
                min-height: 200px;
                background-color: #f0f0f0;
                border-radius: 8px;
                margin-right: 25px;
                flex-shrink: 0;
                width: 100%;
                max-width: 200px;
                display: flex;
                align-items: center;
                justify-content: center;
                color: #999;
                font-size: 11px;
                text-align: center;
            }

            /* Kolom Kanan: Deskripsi */
            .service-content h2 {
                font-size: 20px;
                font-weight: 600;
                color: var(--dark-teal);
                margin-bottom: 10px;
            }
            .service-content p {
                font-size: 14px;
                color: var(--text-grey);
                line-height: 1.6;
            }
            .service-price {
                font-size: 15px;
                font-weight: 600;
                color: var(--primary-teal);
                margin-top: 10px;
            }

            /* Responsive adjustments */
            @media (max-width: 768px) {
                .service-detail-item {
                    flex-direction: column;
                }
                .service-image-placeholder {
                    max-width: 100%;
                    margin-right: 0;
                    margin-bottom: 15px;
                    min-height: 150px;
                }
            }

            /* FOOTER KUSTOM */
            footer {
                background-color: var(--dark-teal);
                color: #ccc;
                padding: 30px 0;
                font-size: 13px;
                margin-top: 60px;
            }
            footer a {
                color: #ccc;
                text-decoration: none;
                margin: 0 15px;
            }
            footer a:hover {
                color: white;
            }

        </style>
    </head>
    <body>

        <%
            // --- LOGIC SESI TERINTEGRASI ---

            // Mendapatkan status login
            boolean isLoggedIn = (session != null && session.getAttribute("isLoggedIn") != null)
                    ? ((Boolean) session.getAttribute("isLoggedIn")).booleanValue() : false;

            // Mendapatkan data user (untuk header logged-in)
            String userFullName = (session.getAttribute("full_name") != null) ? (String) session.getAttribute("full_name") : "User";

            // Logika untuk menentukan menu aktif
            String requestUri = request.getRequestURI();
            String homeActive = requestUri.endsWith("index.jsp") ? "active" : "";
            String doctorsActive = requestUri.endsWith("doctors.jsp") ? "active" : "";
            String locationsActive = requestUri.endsWith("locations.jsp") ? "active" : "";
            String servicesActive = "active"; // Services adalah halaman yang sedang aktif
        %>

        <%@page import="DAO.ServicesDAO, Models.Services, java.util.ArrayList"%>
        <%
            String searchService = request.getParameter("q");
            ServicesDAO sDao = new ServicesDAO();

            if (searchService != null && !searchService.isEmpty()) {
                sDao.where("name LIKE '%" + searchService + "%'");
            }
            ArrayList<Services> allServices = sDao.get();
        %>

        <jsp:include page="header.jsp" />

        <div class="service-banner">
            <div class="container">
                <h1>Our Services</h1>
                <p>
                    Dental Flow menyediakan berbagai layanan perawatan gigi yang dirancang untuk kebutuhan kesehatan dan estetika. Temukan informasi lengkap mengenai setiap layanan, mulai dari penjelasan singkat hingga perkiraan biayanya.
                </p>

                <div class="service-nav-pills">
                    <a class="nav-link active" href="#">Behel Gigi</a>
                    <a class="nav-link" href="#">Bleaching Gigi</a>
                    <a class="nav-link" href="#">Gigi Tiruan</a>
                    <a class="nav-link" href="#">Gum Lifting</a>
                    <a class="nav-link" href="#">Implan Gigi</a>
                    <a class="nav-link" href="#">Operasi Gigi Bungsu</a>
                    <a class="nav-link" href="#">Tambal Gigi</a>
                    <a class="nav-link" href="#">Perawatan Gigi Anak</a>
                    <a class="nav-link" href="#">Perawatan Syaraf Gigi</a>
                    <a class="nav-link" href="#">Invisalign Gigi</a>
                    <a class="nav-link" href="#">Scaling Gigi</a>
                    <a class="nav-link" href="#">Veneer Gigi</a>
                </div>
            </div>
        </div>

        <div class="container mt-5 mb-5">

            <div class="container mt-5 mb-5">
                <% for (Services s : allServices) {%>
                <div class="service-detail-item">
                    <div class="service-image-placeholder">
                        <img src="<%= s.getImagePath()%>" alt="<%= s.getName()%>" style="width:100%; height:100%; object-fit:cover; border-radius: 8px;">
                    </div>
                    <div class="service-content">
                        <h2><%= s.getName()%></h2>
                        <p><%= s.getDescription()%></p>
                        <div class="service-price"><%= s.getPriceRange()%></div>
                    </div>
                </div>
                <% }%>
            </div>

        </div>

        <footer>
            <div class="container text-center">
                <div class="mb-3">
                    <a href="#">Contact</a>
                    <a href="#">About</a>
                    <a href="#">Terms</a>
                    <a href="#">Help</a>
                </div>
                <div style="font-size: 11px; opacity: 0.5;">
                    &copy; 2025 DentalFlow - All rights reserved
                </div>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>