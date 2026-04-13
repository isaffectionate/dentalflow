<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Home</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

        <style>
            :root {
                --primary-teal: #3aafa9;
                --primary-teal-hover: #2b8c86;
                --dark-teal: #17252a;
                --light-bg: #f9fbfb;
                --text-grey: #666;
            }

            body {
                font-family: 'Poppins', sans-serif;
                background-color: var(--light-bg);
                overflow-x: hidden;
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
            } /* Menu Rata Kiri */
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
            .btn-teal {
                background-color: var(--primary-teal);
                color: white;
            }
            .btn-teal:hover {
                background-color: var(--primary-teal-hover);
            }
            .btn-outline-teal {
                /* Normal State */
                --bs-btn-color: var(--primary-teal); /* Warna teks */
                --bs-btn-border-color: var(--primary-teal); /* Warna border */
                --bs-btn-hover-color: #fff; /* Warna teks saat hover/active */
                --bs-btn-hover-bg: var(--primary-teal); /* Warna background saat hover/active */
                --bs-btn-hover-border-color: var(--primary-teal);
                --bs-btn-active-bg: var(--primary-teal-hover); /* Warna background saat diklik */
                --bs-btn-active-border-color: var(--primary-teal-hover);

                /* Tombol out of focus/disabled */
                --bs-btn-disabled-color: var(--primary-teal);
                --bs-btn-disabled-border-color: var(--primary-teal);
            }

            /* --- HOME PAGE STYLES --- */
            .hero-logo-container {
                position: relative;
                text-align: center;
                padding: 40px 0;
                background: white;
            }
            .main-logo-hero {
                width: 250px;
                height: auto;
            }
            .reservation-card {
                background-color: var(--primary-teal);
                border-radius: 20px;
                color: white;
                padding: 40px;
                position: relative;
                overflow: hidden;
                box-shadow: 0 10px 25px rgba(58, 175, 169, 0.2);
            }
            .tooth-mascot {
                max-height: 180px;
                float: right;
                animation: float 3s ease-in-out infinite;
            }
            @keyframes float {
                0% {
                    transform: translateY(0px);
                }
                50% {
                    transform: translateY(-10px);
                }
                100% {
                    transform: translateY(0px);
                }
            }

            .service-card {
                border: 1px solid #eee;
                border-radius: 15px;
                background: white;
                overflow: hidden;
                transition: transform 0.3s;
                height: 100%;
            }
            .service-title {
                color: var(--primary-teal);
                font-weight: 600;
                font-size: 16px;
                margin-bottom: 10px;
            }
            .service-desc {
                font-size: 12px;
                color: var(--text-grey);
                line-height: 1.5;
            }

            .doctor-section {
                background-color: #0b5c5e;
                color: white;
                padding: 60px 0;
                position: relative;
                margin-top: 60px;
                border-radius: 20px;
            }
            .doctor-illustration {
                width: 100%;
                max-width: 250px;
            }

            .map-frame {
                border-radius: 20px;
                overflow: hidden;
                border: 5px solid white;
                box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            }
            .map-img {
                width: 100%;
                height: 250px;
                width: 265px;
                display: block;
            }

            .btn-custom-dark {
                background-color: #1a4a4a;
                color: white;
                border-radius: 8px;
                padding: 10px 25px;
                font-size: 14px;
                border: none;
            }
            .btn-custom-teal {
                background-color: var(--primary-teal);
                color: white;
                border-radius: 8px;
                padding: 10px 25px;
                font-size: 14px;
                border: none;
            }
            .btn-custom-light {
                background-color: rgba(255,255,255,0.2);
                color: white;
                border: 1px solid white;
                border-radius: 8px;
                padding: 8px 20px;
                font-size: 13px;
            }

            footer {
                background-color: #103c3f;
                color: #ccc;
                padding: 30px 0;
                font-size: 13px;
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
            // --- LOGIC SESI TERINTEGRASI (Diambil dari session.jsp) ---

            // Mendapatkan status login
            boolean isLoggedIn = (session != null && session.getAttribute("isLoggedIn") != null)
                    ? ((Boolean) session.getAttribute("isLoggedIn")).booleanValue() : false;

            // Mendapatkan data user (untuk header logged-in)
            String userFullName = (session.getAttribute("full_name") != null) ? (String) session.getAttribute("full_name") : "User";

            // Logika untuk menentukan menu aktif (default Home)
            String requestUri = request.getRequestURI();
            String homeActive = requestUri.endsWith("index.jsp") || requestUri.endsWith("/") || requestUri.endsWith("home") ? "active" : "";
            String doctorsActive = requestUri.endsWith("doctors.jsp") ? "active" : "";
            String locationsActive = requestUri.endsWith("locations.jsp") ? "active" : "";
            String servicesActive = requestUri.endsWith("services.jsp") ? "active" : "";
            if (homeActive.isEmpty() && doctorsActive.isEmpty() && locationsActive.isEmpty() && servicesActive.isEmpty()) {
                homeActive = "active";
            }
        %>


        <jsp:include page="header.jsp" />

        <%@page import="Models.TipsAndTrick"%>
        <%@page import="java.util.ArrayList"%>
        <%@page import="DAO.TipsAndTrickDAO"%>

        <%
            // Inisialisasi DAO dan ambil data tips aktif
            TipsAndTrickDAO tipsDao = new TipsAndTrickDAO();
            ArrayList<TipsAndTrick> activeTips = tipsDao.getActiveTips();
        %>

        <style>
            .tips-carousel .carousel-item {
                height: 310px; /* Sesuaikan tinggi banner */
                background-color: #f0f0f0;
                overflow: hidden;
                box-shadow: 0 10px 30px rgba(0,0,0,0.01);
                margin-top: 20px;    /* Jarak atas */
                margin-bottom: 50px;
                border-radius: 15px;
            }
            .tips-carousel .carousel-item img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                object-position: center;
            }
            .carousel-caption {
                background: linear-gradient(transparent, rgba(0,0,0,0.7));
                width: 100%;
                left: 0;
                bottom: 0;
                padding: 40px 20px;
                text-align: left;
            }
            .tips-carousel .carousel-control-prev,
            .tips-carousel .carousel-control-next {
                width: 45px;
                height: 45px;
                background-color: rgba(58, 175, 169, 0.5); /* Warna teal transparan */
                border-radius: 50%;
                top: 50%;
                transform: translateY(-50%);
                opacity: 0.8;
                transition: all 0.3s ease;
            }

            .tips-carousel .carousel-control-prev:hover,
            .tips-carousel .carousel-control-next:hover {
                background-color: #3aafa9; /* Warna teal solid saat hover */
                opacity: 1;
            }

            /* Geser panah ke tepi luar gambar */
            .tips-carousel .carousel-control-prev {
                left: -25px; /* Sesuaikan angka ini untuk posisi kiri */
            }

            .tips-carousel .carousel-control-next {
                right: -25px; /* Sesuaikan angka ini untuk posisi kanan */
            }

            /* Responsif: Jika layar kecil, panah tetap di dalam agar tidak terpotong */
            @media (max-width: 1200px) {
                .tips-carousel .carousel-control-prev {
                    left: 10px;
                }
                .tips-carousel .carousel-control-next {
                    right: 10px;
                }
            }
        </style>

        <div class="container mt-4">
            <% if (activeTips != null && !activeTips.isEmpty()) { %>
            <div id="tipsCarousel" class="carousel slide tips-carousel" data-bs-ride="carousel" data-bs-interval="3000">
                <div class="carousel-indicators">
                    <% for (int i = 0; i < activeTips.size(); i++) {%>
                    <button type="button" data-bs-target="#tipsCarousel" data-bs-slide-to="<%= i%>" 
                            class="<%= (i == 0) ? "active" : ""%>" aria-current="true"></button>
                    <% } %>
                </div>

                <div class="carousel-inner">
                    <% for (int i = 0; i < activeTips.size(); i++) {
                            TipsAndTrick tip = activeTips.get(i);
                    %>
                    <div class="carousel-item <%= (i == 0) ? "active" : ""%>">
                        <img src="<%= tip.getImagePath()%>" alt="<%= tip.getTitle()%>">
                        <div class="carousel-caption">
                            <div class="container">
                                <span class="badge bg-teal mb-2" style="background-color: #3aafa9;">Tips & Trick</span>
                                <h5><%= tip.getTitle()%></h5>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>

                <button class="carousel-control-prev" type="button" data-bs-target="#tipsCarousel" data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#tipsCarousel" data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                </button>
            </div>
            <% } else { %>
            <div class="alert alert-info border-0 rounded-4 p-4 text-center">
                <i class="bi bi-info-circle fs-2 d-block mb-2"></i>
                Selamat datang di DentalFlow! Pantau terus halaman ini untuk tips kesehatan gigi terbaru.
            </div>
            <% }%>
        </div>

        <div class="container mb-5">

            <div class="reservation-card mb-5">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h2 class="fw-bold mb-3">Reservasi</h2>
                        <p class="mb-4" style="font-size: 14px; opacity: 0.9;">
                            Reservasi lebih mudah. Dapatkan kemudahan mengatur jadwal Perawatan Gigi Anda.<br>
                            Kapan Saja, Di Mana Saja.
                        </p>
                        <%-- Tombol Reservasi: Arahkan ke login jika belum login --%>
                        <a href="<%= isLoggedIn ? "reservation.jsp" : "login.jsp?redirect=reservation.jsp"%>" class="btn btn-custom-dark">Reservasi Sekarang</a>
                    </div>
                    <div class="col-md-4 text-center d-none d-md-block">
                        <img src="asset/images/icon2.png" alt="Happy Tooth" class="tooth-mascot"/> 
                    </div>
                </div>
            </div>

            <div class="d-flex justify-content-between align-items-end mb-4">
                <h4 class="fw-bold text-dark">Our Services</h4>
            </div>

            <%-- Ganti bagian Our Services dengan kode ini --%>
            <%@page import="DAO.ServicesDAO, Models.Services"%>
            <%
                ServicesDAO servicesDao = new ServicesDAO();
                // Mengambil 4 layanan teratas untuk ditampilkan di index
                ArrayList<Services> indexServices = servicesDao.get();
            %>

            <div class="row g-4 mb-2">
                <%
                    int count = 0;
                    for (Services s : indexServices) {
                        if (count >= 4) {
                            break; // Batasi hanya 4 di index
            }%>
                <div class="col-md-3 col-6">
                    <div class="service-card">
                        <div class="service-img-placeholder" style="height: 180px; background-color: #e0e0e0;">
                            <img src="<%= s.getImagePath()%>" alt="<%= s.getName()%>" style="width:100%; height:100%; object-fit:cover;" /> 
                        </div>
                        <div class="service-body" style="padding: 20px;">
                            <div class="service-title"><%= s.getName()%></div>
                            <div class="service-desc"><%= s.getDescription()%></div>
                        </div>
                    </div>
                </div>
                <% count++;
        }%>
            </div>
            <div class="mb-5">
                <a href="services.jsp" class="text-decoration-none" style="font-size: 13px; color: #666; font-weight: 600;">See all services <i class="bi bi-chevron-right"></i></a>
            </div>

            <div class="doctor-section mb-5">
                <div class="container px-5">
                    <div class="row align-items-center">
                        <div class="col-md-4 text-center position-relative">
                            <img src="asset/images/icon1.png" alt="Doctor Tooth" class="doctor-illustration" />
                            <div class="position-absolute top-0 end-0 text-warning fs-1">✦</div>
                        </div>
                        <div class="col-md-8">
                            <h2 class="fw-bold mb-3">Pilih doktermu dan konsultasikan <br>ke dokter gigi terbaik kami</h2>
                            <p class="mb-4" style="opacity: 0.8; font-size: 14px;">
                                Semua profesional dan ahli yang berpengalaman siap memberikan perawatan terbaik.
                            </p>
                            <a href="doctor.jsp" class="btn btn-custom-light">Lihat Dokter Spesialis</a>
                        </div>
                    </div>
                </div>
            </div>

            <div class="location-section">
                <div class="row align-items-center justify-content-center">

                    <div class="col-md-3 mb-4 mb-md-0 px-md-4">
                        <div class="map-frame">
                            <img src="asset/images/icon4.png" alt="Map Location" class="map-img" />
                        </div>
                    </div>

                    <div class="col-md-9 ps-md-5 px-md-4">
                        <h2 class="fw-bold text-teal mb-3" style="color: #0b5c5e;">Temukan DentalFlow</h2>
                        <p class="text-muted mb-4">
                            Tersebar di berbagai kota, lihat daftar klinik gigi terdekat dari lokasimu.
                        </p>
                        <a href="subsidiary.jsp" class="btn btn-custom-teal">Lihat Daftar Lokasi</a>
                    </div>
                </div>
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