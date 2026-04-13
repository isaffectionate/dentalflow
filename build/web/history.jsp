<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>History - DentalFlow</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        :root {
            --primary-teal: #3aafa9;
            --dark-teal: #1a4a4a;
            --light-bg: #f9fbfb;
            --text-grey: #666;
            --blue-confirmed: #3aafa9; /* Biru/Teal untuk status 'Terkonfirmasi' */
            --green-done: #2ecc71;    /* Hijau untuk status 'Selesai' */
            --red-cancel: #e74c3c;    /* Merah untuk status 'Dibatalkan' */
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: white;
        }

        /* --- 1. JUDUL & FILTER TABS --- */
        .history-title {
            font-weight: 700;
            color: var(--dark-teal);
            margin-top: 20px;
            margin-bottom: 30px;
            text-align: center;
            font-size: 2.5rem;
        }
        
        /* Tabs Filter (Sesuai Desain) */
        .history-nav .nav-link {
            border-radius: 8px;
            padding: 10px 30px;
            font-weight: 500;
            color: var(--text-grey);
            background-color: white;
            border: 1px solid #ddd;
            margin: 0 5px;
            transition: all 0.3s;
        }
        .history-nav .nav-link.active {
            background-color: var(--primary-teal);
            color: white;
            border-color: var(--primary-teal);
        }

        /* --- 2. HISTORY CARD --- */
        .history-card {
            background: white;
            border-radius: 10px;
            border: 1px solid #eee;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            position: relative;
        }
        .history-card h5 {
            font-weight: 600;
            color: var(--dark-teal);
            font-size: 16px;
            margin-bottom: 10px;
        }
        .history-detail {
            font-size: 13px;
            color: #444;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
        }
        .history-detail i {
            font-size: 15px;
            margin-right: 8px;
            color: var(--primary-teal);
        }
        .history-link {
            font-size: 13px;
            font-weight: 500;
            color: var(--primary-teal);
            text-decoration: none;
            margin-top: 10px;
            display: inline-block;
        }
        
        /* Status Badges */
        .status-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            font-size: 11px;
            font-weight: 600;
            padding: 5px 10px;
            border-radius: 5px;
            color: white;
        }
        .status-confirmed { background-color: var(--blue-confirmed); }
        .status-cancelled { background-color: var(--red-cancel); }
        .status-completed { background-color: var(--green-done); }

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

    <div class="container" style="max-width: 850px;">
        
        <h1 class="history-title">Riwayat</h1>
        
        <div class="d-flex justify-content-center mb-5">
            <ul class="nav nav-pills history-nav" id="historyTab" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active" id="semua-tab" data-bs-toggle="pill" data-bs-target="#semua" type="button" role="tab">Semua</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="reservasi-tab" data-bs-toggle="pill" data-bs-target="#reservasi" type="button" role="tab">Reservasi</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="selesai-tab" data-bs-toggle="pill" data-bs-target="#selesai" type="button" role="tab">Selesai</button>
                </li>
            </ul>
        </div>

        <div class="tab-content" id="historyTabContent">
            
            <div class="tab-pane fade show active" id="semua" role="tabpanel">

                <%-- Simulasi Looping Daftar Riwayat --%>
                
                <%-- 1. Terkonfirmasi (Active Reservation) --%>
                <div class="history-card">
                    <h5>Pembersihan Karang Gigi</h5>
                    <div class="status-badge status-confirmed">Terkonfirmasi</div>
                    
                    <div class="history-detail">
                        <i class="bi bi-person-circle"></i> drg. Muhammad Ahsan Said
                    </div>
                    <div class="history-detail">
                        <i class="bi bi-geo-alt-fill"></i> DentalFlow Bojongsoang
                    </div>
                    <div class="history-detail">
                        <i class="bi bi-calendar-event"></i> 25 November 2025, 10:00
                    </div>
                    <a href="history-detail.jsp?id=1" class="history-link">Lihat Detail <i class="bi bi-arrow-right"></i></a>
                </div>

                <%-- 2. Dibatalkan --%>
                <div class="history-card">
                    <h5>Konsultasi Ortodonti</h5>
                    <div class="status-badge status-cancelled">Dibatalkan</div>
                    
                    <div class="history-detail">
                        <i class="bi bi-person-circle"></i> drg. Rizky Ramadhan, Sp.Ort
                    </div>
                    <div class="history-detail">
                        <i class="bi bi-geo-alt-fill"></i> DentalFlow Bojongsoang
                    </div>
                    <div class="history-detail">
                        <i class="bi bi-calendar-event"></i> 14 April 2025, 10:00
                    </div>
                    <a href="history-detail.jsp?id=2" class="history-link">Lihat Detail <i class="bi bi-arrow-right"></i></a>
                </div>
                
                <%-- 3. Selesai (Completed) --%>
                <div class="history-card">
                    <h5>Pembersihan Karang Gigi</h5>
                    <div class="status-badge status-completed">Selesai</div>
                    
                    <div class="history-detail">
                        <i class="bi bi-person-circle"></i> drg. Muhammad Ahsan Said
                    </div>
                    <div class="history-detail">
                        <i class="bi bi-geo-alt-fill"></i> DentalFlow Bojongsoang
                    </div>
                    <div class="history-detail">
                        <i class="bi bi-calendar-event"></i> 25 November 2024, 10:00
                    </div>
                    <a href="history-detail.jsp?id=3" class="history-link">Lihat Detail <i class="bi bi-arrow-right"></i></a>
                </div>

                <%-- Akhir Simulasi Looping --%>
            </div>
            
            <div class="tab-pane fade" id="reservasi" role="tabpanel">
                 <p class="text-center text-muted pt-3">Daftar janji temu yang masih aktif dan menunggu konfirmasi.</p>
                 <%-- Di sini Anda hanya akan me-loop data yang statusnya 'Terkonfirmasi' atau 'Pending' --%>
                 <div class="history-card">... (Data Terkonfirmasi akan ditampilkan di sini) ...</div>
            </div>

            <div class="tab-pane fade" id="selesai" role="tabpanel">
                <p class="text-center text-muted pt-3">Daftar janji temu yang telah selesai atau dibatalkan.</p>
                <%-- Di sini Anda hanya akan me-loop data yang statusnya 'Selesai' atau 'Dibatalkan' --%>
                <div class="history-card">... (Data Selesai dan Dibatalkan akan ditampilkan di sini) ...</div>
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
                &copy; 2024 DentalFlow - All rights reserved
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>