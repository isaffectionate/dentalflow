<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>History Details - DentalFlow</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        :root {
            --primary-teal: #3aafa9;
            --dark-teal: #1a4a4a;
            --light-bg: #f9fbfb;
            --text-grey: #666;
            --green-done: #2ecc71;    /* Hijau untuk status 'Selesai' */
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: white;
        }

        /* --- 1. DETAIL SECTION --- */
        .detail-card {
            background: white;
            padding: 30px 0;
            max-width: 900px;
            margin: 0 auto;
        }
        
        /* Judul dan Status */
        .detail-card h1 {
            font-weight: 600;
            color: var(--dark-teal);
            font-size: 24px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
        }
        .status-badge {
            font-size: 13px;
            font-weight: 600;
            padding: 5px 12px;
            border-radius: 5px;
            color: white;
            background-color: var(--green-done);
            margin-left: 15px;
        }

        /* Informasi Pasien & Lokasi (Kiri) */
        .info-block {
            padding-right: 20px;
        }
        .info-detail {
            font-size: 14px;
            color: #444;
            margin-bottom: 12px;
            display: flex;
            align-items: flex-start;
        }
        .info-detail i {
            font-size: 18px;
            margin-right: 10px;
            color: var(--primary-teal);
            min-width: 20px;
        }
        .info-detail span {
            line-height: 1.5;
        }
        .info-detail.doctor-name {
            font-weight: 600;
            color: var(--dark-teal);
        }
        .info-detail small {
            font-size: 12px;
            font-weight: 400;
            color: var(--text-grey);
            display: block;
            margin-top: -3px;
        }

        /* Catatan Pasien (Kanan) */
        .patient-note-box {
            background-color: var(--light-bg);
            border-left: 3px solid var(--primary-teal);
            padding: 15px;
            border-radius: 5px;
            font-size: 14px;
            color: #444;
            min-height: 120px;
        }
        .note-title {
            font-weight: 600;
            font-size: 15px;
            color: var(--dark-teal);
            margin-bottom: 8px;
        }

        /* --- 2. HASIL PEMERIKSAAN --- */
        .examination-results {
            margin-top: 40px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        .examination-results h2 {
            font-size: 18px;
            font-weight: 600;
            color: var(--dark-teal);
            margin-bottom: 20px;
        }
        .examination-results ul {
            list-style: none;
            padding-left: 0;
        }
        .examination-results li {
            font-size: 14px;
            color: #333;
            margin-bottom: 10px;
            position: relative;
            padding-left: 25px;
        }
        .examination-results li::before {
            content: "\f26a"; /* Bootstrap Icon: bi-check-circle */
            font-family: "bootstrap-icons";
            position: absolute;
            left: 0;
            top: 0;
            color: var(--primary-teal);
            font-weight: 900;
        }

        /* --- 3. FOTO HASIL PEMERIKSAAN --- */
        .photo-placeholder {
            background-color: #f0f0f0;
            height: 180px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #999;
            font-size: 2rem;
        }
        
        /* FOOTER KUSTOM */
        footer {
            background-color: var(--dark-teal);
            color: #ccc;
            padding: 30px 0;
            font-size: 13px;
            margin-top: 60px;
        }
        footer a { color: #ccc; text-decoration: none; margin: 0 15px; }
        footer a:hover { color: white; }
    </style>
</head>
<body>

    <jsp:include page="header.jsp" />

    <div class="container">
        
        <div class="detail-card">
            
            <h1>
                Pembersihan Karang Gigi
                <span class="status-badge">Selesai</span>
            </h1>

            <div class="row">
                <div class="col-md-6 info-block">
                    <div class="info-detail doctor-name">
                        <i class="bi bi-person-circle"></i> 
                        <div>
                            drg. Muhammad Ahsan Said
                            <small>Spesialis Periodonsia</small>
                        </div>
                    </div>
                    
                    <div class="info-detail">
                        <i class="bi bi-geo-alt-fill"></i> 
                        <span>
                            DentalFlow Bojongsoang <br>
                            Jl. Raya Bojongsoang No. 11, Bojongsoang, Kota Bandung, 40287
                        </span>
                    </div>

                    <div class="info-detail">
                        <i class="bi bi-calendar-event"></i> 
                        <span>25 November 2025</span>
                    </div>

                    <div class="info-detail">
                        <i class="bi bi-clock-fill"></i> 
                        <span>10:00 AM</span>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="patient-note-box">
                        <div class="note-title">Catatan Pasien</div>
                        Saya merasakan nyeri ringan di bagian gigi belakang kiri dan ingin melakukan pembersihan karang gigi secara rutin.
                    </div>
                </div>
            </div>


            <div class="examination-results">
                <h2><i class="bi bi-journal-medical me-2 text-dark-teal"></i> Hasil Pemeriksaan</h2>
                
                <ul>
                    <li>Kondisi gigi belakang kiri terdapat karang ringan yang perlu dibersihkan</li>
                    <li>Gusi tampak sedikit meradang akibat penumpukan plak</li>
                    <li>Tidak ditemukan kerusakan gigi atau karies yang signifikan</li>
                    <li>Kondisi gigi secara keseluruhan dalam keadaan baik</li>
                </ul>
            </div>

            <div class="examination-results">
                <h2>Foto Hasil Pemeriksaan</h2>
                
                <div class="row g-3">
                    <div class="col-md-4">
                        <div class="photo-placeholder">
                            <i class="bi bi-image"></i>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="photo-placeholder">
                            <i class="bi bi-image"></i>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="photo-placeholder">
                            <i class="bi bi-image"></i>
                        </div>
                    </div>
                </div>
            </div>

        </div> </div> <footer>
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