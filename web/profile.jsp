<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.UsersDAO, DAO.PatientDAO, DAO.DoctorDAO"%>
<%@page import="Models.Users, Models.Patient, Models.Doctor"%>
<%@include file="session.jsp" %>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Profil Saya - DentalFlow</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />
    <style>
        .profile-card { border-radius: 15px; border: none; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
        .info-label { color: #888; font-size: 13px; margin-bottom: 2px; }
        .info-value { font-weight: 500; color: #333; margin-bottom: 15px; }
    </style>
</head>
<body class="bg-light">

    <%@include file="header.jsp" %>

    <%
        // Cek login
        if (!isLoggedIn) {
            response.sendRedirect("login.jsp?message=not_logged_in");
            return;
        }

        // Variabel penampung informasi tambahan
        String phone = "-";
        String extraInfoLabel = "";
        String extraInfoValue = "";

        // Ambil data detail berdasarkan role pengguna
        if (roleId == 3) { // PATIENT
            PatientDAO pDao = new PatientDAO();
            Patient p = pDao.getPatientDetails(userId);
            if (p != null) phone = p.getPhone();
        } else if (roleId == 2) { // DOCTOR
            DoctorDAO dDao = new DoctorDAO();
            Doctor d = dDao.getDoctorDetails(userId); // Pastikan method ini ada di DoctorDAO
            if (d != null) {
                phone = d.getPhone();
                extraInfoLabel = "Spesialis";
                extraInfoValue = d.getSpecialist();
            }
        }
    %>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card profile-card">
                    <div class="card-body p-5">
                        <div class="d-flex align-items-center mb-4">
                            <img src="https://ui-avatars.com/api/?name=<%= fullName %>&size=100&background=3aafa9&color=fff" class="rounded-circle me-4" alt="Avatar">
                            <div>
                                <h3 class="mb-0 fw-bold"><%= fullName %></h3>
                                <span class="badge bg-teal" style="background-color: #3aafa9;"><%= roleName %></span>
                            </div>
                        </div>

                        <hr class="my-4" style="opacity: 0.1;">

                        <div class="row">
                            <div class="col-md-6">
                                <div class="info-label">Email Address</div>
                                <div class="info-value"><%= email %></div>

                                <div class="info-label">Nomor Telepon</div>
                                <div class="info-value"><%= phone %></div>
                            </div>
                            <div class="col-md-6">
                                <div class="info-label">Jenis Kelamin</div>
                                <div class="info-value"><%= (session.getAttribute("gender") != null) ? session.getAttribute("gender") : "-" %></div>

                                <% if (!extraInfoLabel.isEmpty()) { %>
                                    <div class="info-label"><%= extraInfoLabel %></div>
                                    <div class="info-value"><%= extraInfoValue %></div>
                                <% } %>
                            </div>
                        </div>

                        <div class="mt-4">
                            <a href="edit-profile.jsp" class="btn btn-outline-teal btn-sm me-2">Edit Profil</a>
                            <a href="change-password.jsp" class="btn btn-light btn-sm">Ganti Password</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>