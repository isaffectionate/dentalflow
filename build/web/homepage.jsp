<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - DentalFlow</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        :root {
            --primary-teal: #3aafa9;
            --dark-teal: #17252a;
            --light-bg: #f9fbfb;
            --text-grey: #666;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--light-bg);
            overflow-x: hidden;
        }

        /* --- Custom Styles (Sama seperti Homepage sebelumnya) --- */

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
            0% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
            100% { transform: translateY(0px); }
        }

        .service-card {
            border: 1px solid #eee;
            border-radius: 15px;
            background: white;
            overflow: hidden;
            transition: transform 0.3s;
            height: 100%;
        }
        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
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
            height: auto;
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
        footer a { color: #ccc; text-decoration: none; margin: 0 15px; }
        footer a:hover { color: white; }
    </style>
</head>
<body>

    <jsp:include page="header.jsp" />

    <div class="hero-logo-container">
        <img src="asset/images/logo-large.png" alt="DentalFlow Logo" class="main-logo-hero">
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
                    <a href="reservation.jsp" class="btn btn-custom-dark">Reservasi Sekarang</a>
                </div>
                <div class="col-md-4 text-center d-none d-md-block">
                    <img src="https://cdn-icons-png.flaticon.com/512/2867/2867332.png" alt="Happy Tooth" class="tooth-mascot" style="filter: brightness(0) invert(1);"> 
                </div>
            </div>
        </div>

        <div class="d-flex justify-content-between align-items-end mb-4">
            <h4 class="fw-bold text-dark">Our Services</h4>
        </div>

        <div class="row g-4 mb-2">
            <div class="col-md-3 col-6">
                <div class="service-card">
                    <div class="service-img-placeholder" style="height: 180px; background-color: #e0e0e0;">
                        <img src="asset/images/service-behel.jpg" alt="Behel" style="width:100%; height:100%; object-fit:cover;"> 
                    </div>
                    <div class="service-body" style="padding: 20px;">
                        <div class="service-title">Behel Gigi</div>
                        <div class="service-desc">
                            Gigi rapi sempurna dengan perawatan oleh ortodontis berpengalaman.
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-3 col-6">
                <div class="service-card">
                    <div class="service-img-placeholder" style="height: 180px; background-color: #e0e0e0;">
                         <img src="asset/images/service-bleaching.jpg" alt="Bleaching" style="width:100%; height:100%; object-fit:cover;">
                    </div>
                    <div class="service-body" style="padding: 20px;">
                        <div class="service-title">Bleaching Gigi</div>
                        <div class="service-desc">
                            Hasil makin cerah alami dalam 1x kunjungan dengan prosedur nyaman.
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-3 col-6">
                <div class="service-card">
                    <div class="service-img-placeholder" style="height: 180px; background-color: #e0e0e0;">
                        <img src="asset/images/service-gigi-palsu.jpg" alt="Gigi Tiruan" style="width:100%; height:100%; object-fit:cover;">
                    </div>
                    <div class="service-body" style="padding: 20px;">
                        <div class="service-title">Gigi Tiruan</div>
                        <div class="service-desc">
                            Kembalikan senyum percaya dirimu dengan gigi tiruan berkualitas.
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-3 col-6">
                <div class="service-card">
                    <div class="service-img-placeholder" style="height: 180px; background-color: #e0e0e0;">
                        <img src="asset/images/service-gum.jpg" alt="Gum Lifting" style="width:100%; height:100%; object-fit:cover;">
                    </div>
                    <div class="service-body" style="padding: 20px;">
                        <div class="service-title">Gum Lifting</div>
                        <div class="service-desc">
                            Perbaiki senyum indahmu dengan bentuk gusi yang proporsional alami.
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="mb-5">
             <a href="services.jsp" class="text-decoration-none" style="font-size: 13px; color: #666; font-weight: 600;">See all services <i class="bi bi-chevron-right"></i></a>
        </div>

        <div class="doctor-section mb-5">
            <div class="container px-5">
                <div class="row align-items-center">
                    <div class="col-md-4 text-center position-relative">
                        <img src="https://cdn-icons-png.flaticon.com/512/6401/6401438.png" alt="Doctor Tooth" class="doctor-illustration">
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
            <div class="row align-items-center">
                <div class="col-md-6 mb-4 mb-md-0">
                    <div class="map-frame">
                        <img src="asset/images/map-placeholder.jpg" alt="Map Location" class="map-img">
                    </div>
                </div>
                <div class="col-md-6 ps-md-5">
                    <h2 class="fw-bold text-teal mb-3" style="color: #0b5c5e;">Temukan DentalFlow</h2>
                    <p class="text-muted mb-4">
                        Tersebar di berbagai kota, lihat daftar klinik gigi terdekat dari lokasimu.
                    </p>
                    <a href="subsidiary.jsp" class="btn btn-custom-teal">Lihat Daftar Lokasi</a>
                </div>
            </div>
        </div>

    </div> <footer>
        <div class="container text-center">
            <div class="mb-3">
                <a href="#">Contact</a>
                <a href="#">About</a>
                <a href="#">Terms</a>
                <a href="#">Help</a>
            </div>
            <div style="font-size: 11px; opacity: 0.5;">
                &copy; 2024 DentalFlow - All rights reserved
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>