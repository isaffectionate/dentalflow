<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Locations - DentalFlow</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

        <style>
            :root {
                --primary-teal: #3aafa9;
                --primary-teal-hover: #2b8c86;
                --custom-teal: #35A29F; /* Warna kustom tombol */
                --dark-teal: #0b5c5e;
                --light-bg: #f9fbfb;
                --text-grey: #666;
                --secondary-blue: #1abc9c;
            }

            body {
                font-family: 'Poppins', sans-serif;
                background-color: white;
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

            /* --- 1. INTRO HEADER SECTION --- */
            .intro-header-location {
                padding: 40px 0;
                text-align: center;
            }
            .intro-header-location h1 {
                font-weight: 700;
                color: var(--dark-teal);
                margin-bottom: 20px;
            }
            .intro-header-location p {
                max-width: 800px;
                margin: 0 auto;
                font-size: 15px;
                line-height: 1.6;
                color: var(--text-grey);
            }

            /* --- 2. FILTER DROPDOWN --- */
            .city-filter-dropdown {
                width: 100%;
                max-width: 300px;
                margin: 30px auto;
                border-radius: 10px;
                border: 1px solid #ddd;
                padding: 10px 15px;
                font-size: 15px;
                color: #444;
                font-family: 'Poppins', sans-serif !important;
            }

            /* --- 3. LOCATION CARD LIST --- */
            .location-card {
                background: white;
                border-radius: 10px;
                border: 1px solid #eee;
                box-shadow: 0 3px 10px rgba(0,0,0,0.05);
                padding: 20px;
                height: 100%;
                transition: transform 0.3s;
            }
            .location-card:hover {
                transform: translateY(-3px);
                box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            }
            .location-name {
                font-weight: 600;
                font-size: 18px;
                color: var(--primary-teal);
                margin-bottom: 15px;
                padding-bottom: 10px;
                border-bottom: 2px solid var(--primary-teal);
                display: inline-block;
            }
            .location-detail {
                font-size: 13px;
                color: var(--text-grey);
                margin-bottom: 8px;
                display: flex;
                align-items: flex-start;
            }
            .location-detail i {
                margin-right: 8px;
                font-size: 15px;
                color: var(--dark-teal);
                margin-top: 2px;
            }
            .location-detail span {
                word-break: break-word;
            }
            .btn-location {
                background-color: var(--primary-teal);
                color: white;
                border-radius: 8px;
                padding: 8px 15px;
                font-size: 13px;
                font-weight: 600;
                border: none;
                width: 100%;
                margin-top: 15px;
            }
            .btn-location:hover {
                background-color: var(--dark-teal);
                color: white;
            }

            /* --- 4. PAGINATION --- */
            .pagination .page-link {
                color: #666;
                border: 1px solid #ddd;
                border-radius: 50% !important;
                width: 35px;
                height: 35px;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 3px;
                transition: all 0.3s;
            }
            .pagination .page-item.active .page-link,
            .pagination .page-link:hover {
                background-color: var(--primary-teal);
                border-color: var(--primary-teal);
                color: white;
            }
            .pagination .page-item.disabled .page-link {
                background-color: transparent;
                border-color: #eee;
                color: #ccc;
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
            String locationsActive = "active"; // Locations adalah halaman yang sedang aktif
            String servicesActive = requestUri.endsWith("services.jsp") ? "active" : "";
        %>


        <jsp:include page="header.jsp" />

        <div class="container mt-4">

            <div class="intro-header-location">
                <h1>Find DentalFlow in Your Town</h1>
                <p>
                    DentalFlow tersebar di 58 cabang di Jabodetabek, Karawang, Bandung, Semarang, Surabaya, dan Bali. Temukan cabang DentalFlow terdekat di lokasimu dan dapatkan pelayanan perawatan gigi terbaik dari dokter gigi spesialis berpengalaman.
                </p>
            </div>

            <div class="d-flex justify-content-center mb-5">
                <select class="form-select city-filter-dropdown" id="cityFilter">
                    <option value="">Semua Kota</option>
                    <option value="Bandung">Bandung</option>
                    <option value="Jakarta">Jakarta</option>
                    <option value="Surabaya">Surabaya</option>
                    <option value="Bali">Bali</option>
                    <option value="Semarang">Semarang</option>
                </select>
            </div>

            <%@page import="DAO.SubsidiaryDAO, Models.Subsidiary, java.util.ArrayList"%>
            <%
                String cityFilter = request.getParameter("city");
                SubsidiaryDAO subDao = new SubsidiaryDAO();

                if (cityFilter != null && !cityFilter.isEmpty()) {
                    subDao.where("address LIKE '%" + cityFilter + "%'");
                }
                ArrayList<Subsidiary> allSubs = subDao.get();
            %>

            <div class="row g-4 mb-5">
                <% for (Subsidiary loc : allSubs) {%>
                <div class="col-lg-3 col-md-4 col-sm-6 col-12">
                    <div class="location-card">
                        <div class="location-name"><%= loc.getName()%></div>
                        <div class="location-detail">
                            <i class="bi bi-geo-alt-fill"></i>
                            <span><%= loc.getAddress()%></span>
                        </div>
                        <div class="location-detail">
                            <i class="bi bi-telephone-fill"></i>
                            <span><%= loc.getContact()%></span>
                        </div>
                        <div class="location-detail">
                            <i class="bi bi-envelope-fill"></i>
                            <span><%= loc.getEmail()%></span>
                        </div>
                        <button class="btn btn-location" onclick="window.open('<%= loc.getLocationURL()%>', '_blank')">
                            LOCATION
                        </button>
                    </div>
                </div>
                <% }%>
            </div>

            <div class="d-flex justify-content-center mt-4">
                <nav>
                    <ul class="pagination">
                        <li class="page-item disabled">
                            <a class="page-link" href="#"><i class="bi bi-chevron-left"></i></a>
                        </li>
                        <li class="page-item active"><a class="page-link" href="#">1</a></li>
                        <li class="page-item"><a class="page-link" href="#">2</a></li>
                        <li class="page-item"><a class="page-link" href="#">3</a></li>
                        <li class="page-item"><a class="page-link" href="#">4</a></li>
                        <li class="page-item"><a class="page-link" href="#">5</a></li>
                        <li class="page-item">
                            <a class="page-link" href="#"><i class="bi bi-chevron-right"></i></a>
                        </li>
                    </ul>
                </nav>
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