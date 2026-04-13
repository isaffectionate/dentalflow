<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.*, Models.*, java.util.ArrayList"%>
<%@include file="../session.jsp" %>
<%
    // Validasi Login Admin
    if (!isLoggedIn || roleId != 1) { 
        response.sendRedirect("../login.jsp?error=unauthorized");
        return;
    }

    // Mengambil Statistik Menggunakan Metode Count (Aman & Cepat)
    int totalDoctors = new DoctorDAO().getTotalDoctors(null, null, null);
    int totalPatients = new PatientDAO().getTotalPatients();
    int totalServices = new ServicesDAO().getTotalServices();
    int totalSubsidiaries = new SubsidiaryDAO().getTotalSubsidiaries();
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - DentalFlow</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root { --primary-teal: #3aafa9; --dark-teal: #1a4a4a; --light-bg: #f4f7f6; }
        
        body { display: flex; min-height: 100vh; background-color: var(--light-bg); font-family: 'Poppins', sans-serif; }
        
        /* --- MAIN CONTENT --- */
        .main-content { flex: 1; margin-left: 260px; padding: 40px; }
        
        /* Statistik Cards */
        .stat-card { 
            border: none; 
            border-radius: 12px; 
            box-shadow: 0 2px 10px rgba(0,0,0,0.03); 
            transition: transform 0.3s; 
            background: white;
            padding: 25px;
            height: 100%;
        }
        .stat-card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.05); }
        .stat-icon {
            width: 50px; height: 50px;
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 24px;
        }
        
        /* Menu Management Cards */
        .menu-card {
            background: white;
            border: 1px solid #eee;
            border-radius: 12px;
            padding: 30px 20px;
            text-align: center;
            transition: 0.3s;
            text-decoration: none;
            color: #444;
            display: block;
            height: 100%;
        }
        .menu-card:hover {
            border-color: var(--primary-teal);
            background-color: #f0fdfd;
            color: var(--primary-teal);
            transform: translateY(-3px);
        }
        .menu-icon {
            font-size: 40px;
            margin-bottom: 15px;
            color: var(--primary-teal);
        }
        .section-title { color: var(--dark-teal); font-weight: 700; border-left: 5px solid var(--primary-teal); padding-left: 15px; margin-bottom: 20px; }
    </style>
</head>
<body>

    <jsp:include page="navigation.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h4 class="section-title">Ringkasan Statistik</h4>
                <p class="text-muted">Pantau perkembangan klinik DentalFlow hari ini.</p>
            </div>
            <div class="d-flex align-items-center gap-2">
                <img src="../asset/images/icon2.png" class="rounded-circle border" width="40" height="40">
                <div>
                    <div class="fw-bold small"><%= (session.getAttribute("full_name") != null) ? session.getAttribute("full_name") : "Admin" %></div>
                    <div class="small text-muted" style="font-size: 11px;">Administrator</div>
                </div>
            </div>
        </div>
        
        <div class="row g-4 mb-5">
            <div class="col-xl-3 col-md-6">
                <div class="stat-card d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small fw-bold">TOTAL PASIEN</p>
                        <h2 class="fw-bold mb-0 text-dark"><%= totalPatients %></h2>
                    </div>
                    <div class="stat-icon bg-primary bg-opacity-10 text-primary">
                        <i class="bi bi-people-fill"></i>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-md-6">
                <div class="stat-card d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small fw-bold">TOTAL DOKTER</p>
                        <h2 class="fw-bold mb-0 text-dark"><%= totalDoctors %></h2>
                    </div>
                    <div class="stat-icon bg-success bg-opacity-10 text-success">
                        <i class="bi bi-person-badge-fill"></i>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-md-6">
                <div class="stat-card d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small fw-bold">LAYANAN AKTIF</p>
                        <h2 class="fw-bold mb-0 text-dark"><%= totalServices %></h2>
                    </div>
                    <div class="stat-icon bg-warning bg-opacity-10 text-warning">
                        <i class="bi bi-heart-pulse-fill"></i>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-md-6">
                <div class="stat-card d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small fw-bold">TOTAL CABANG</p>
                        <h2 class="fw-bold mb-0 text-dark"><%= totalSubsidiaries %></h2>
                    </div>
                    <div class="stat-icon bg-info bg-opacity-10 text-info">
                        <i class="bi bi-buildings-fill"></i>
                    </div>
                </div>
            </div>
        </div>
        <h4 class="section-title">Menu Manajemen</h4>
        <div class="row g-3">
            <div class="col-md-4 col-sm-6">
                <a href="manageSubsidiary.jsp" class="menu-card">
                    <i class="bi bi-hospital menu-icon"></i>
                    <h5 class="fw-bold">Kelola Cabang</h5>
                    <p class="small text-muted mb-0">Tambah atau edit lokasi klinik</p>
                </a>
            </div>
            <div class="col-md-4 col-sm-6">
                <a href="manageDoctor.jsp" class="menu-card">
                    <i class="bi bi-person-lines-fill menu-icon"></i>
                    <h5 class="fw-bold">Kelola Dokter</h5>
                    <p class="small text-muted mb-0">Atur jadwal dan profil dokter</p>
                </a>
            </div>
            <div class="col-md-4 col-sm-6">
                <a href="manageServices.jsp" class="menu-card">
                    <i class="bi bi-clipboard2-pulse menu-icon"></i>
                    <h5 class="fw-bold">Kelola Layanan</h5>
                    <p class="small text-muted mb-0">Update harga dan jenis layanan</p>
                </a>
            </div>
            <div class="col-md-4 col-sm-6">
                <a href="managePatient.jsp" class="menu-card">
                    <i class="bi bi-people menu-icon"></i>
                    <h5 class="fw-bold">Data Pasien</h5>
                    <p class="small text-muted mb-0">Lihat database pasien terdaftar</p>
                </a>
            </div>
            <div class="col-md-4 col-sm-6">
                <a href="manageReservation.jsp" class="menu-card">
                    <i class="bi bi-calendar-check menu-icon"></i>
                    <h5 class="fw-bold">Riwayat Reservasi</h5>
                    <p class="small text-muted mb-0">Pantau booking masuk & selesai</p>
                </a>
            </div>
            <div class="col-md-4 col-sm-6">
                <a href="manageFeedback.jsp" class="menu-card">
                    <i class="bi bi-chat-square-quote menu-icon"></i>
                    <h5 class="fw-bold">Feedback & Ulasan</h5>
                    <p class="small text-muted mb-0">Lihat kritik dan saran pasien</p>
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>