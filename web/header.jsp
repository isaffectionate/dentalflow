<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="session.jsp" %>

<%    // Logika untuk menentukan menu aktif berdasarkan URI
    String requestUri = request.getRequestURI();
    String homeActive = (requestUri.endsWith("index.jsp") || requestUri.endsWith("/")) ? "active" : "";
    String doctorsActive = requestUri.endsWith("doctor.jsp") ? "active" : "";
    String locationsActive = requestUri.endsWith("subsidiary.jsp") ? "active" : "";
    String servicesActive = requestUri.endsWith("services.jsp") ? "active" : "";
%>

<style>
    :root {
        --primary-teal: #3aafa9;
        --primary-teal-hover: #2b8c86;
        --custom-teal: #35A29F;
        --dark-teal: #1a4a4a;
    }

    /* --- NAVBAR STYLES --- */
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
    .nav-item-dental:hover, .nav-item-dental.active {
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
    .profile-avatar {
        width: 35px;
        height: 35px;
        border-radius: 50%;
        object-fit: cover;
        border: 1px solid #ddd;
    }

    .icon-action-img {
        width: 35px;  /* Sesuaikan dengan ukuran font-size ikon sebelumnya (22px) */
        height: 35px;
        object-fit: contain;
        vertical-align: middle;
        transition: transform 0.3s ease;
    }

    .icon-action-img:hover {
        transform: scale(1.1); /* Memberikan efek sedikit membesar saat diarahkan kursor */
    }
    /* Tombol Style */
    .btn-teal {
        background-color: var(--custom-teal);
        color: white;
        border: none;
    }
    .btn-teal:hover {
        background-color: var(--primary-teal-hover);
        color: white;
    }

    .btn-outline-teal {
        color: var(--custom-teal);
        border: 1px solid var(--custom-teal);
    }
    .btn-outline-teal:hover {
        background-color: var(--custom-teal);
        color: white;
    }

    /* Padding body agar tidak tertutup navbar fixed */
    body {
        padding-top: 80px;
    }
</style>

<header>
    <nav class="navbar navbar-expand-lg navbar-dental">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.jsp">
                <img src="asset/images/logo.png" alt="DentalFlow" class="logo-dental">
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarContent">
                <div class="navbar-nav me-auto nav-center">
                    <a href="index.jsp" class="nav-item-dental <%= homeActive%>">Home</a>
                    <a href="doctor.jsp" class="nav-item-dental <%= doctorsActive%>">Doctors</a>
                    <a href="subsidiary.jsp" class="nav-item-dental <%= locationsActive%>">Locations</a>
                    <a href="services.jsp" class="nav-item-dental <%= servicesActive%>">Services</a>
                </div>

                <div class="d-flex align-items-center gap-4">
                    <% if (isLoggedIn) {%>
                    <a href="history.jsp" title="Riwayat Janji Temu" class="text-decoration-none">
                        <img src="asset/images/icon_history.png" alt="Riwayat" class="icon-action-img">
                    </a>
                    <div class="dropdown">
                        <a href="#" class="d-flex align-items-center text-decoration-none dropdown-toggle hide-arrow" id="userDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                            <img src="https://ui-avatars.com/api/?name=<%= fullName%>&background=3aafa9&color=fff" alt="Profile" class="profile-avatar">
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end shadow border-0" aria-labelledby="userDropdown">
                            <li><h6 class="dropdown-header">Halo, <%= fullName%></h6></li>
                            <li><a class="dropdown-item" href="profile.jsp"><i class="bi bi-person me-2"></i>Profile</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item text-danger" href="LogoutServlet"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                        </ul>
                    </div>
                    <% } else { %>
                    <div class="d-flex gap-2">
                        <a href="login.jsp" class="btn btn-outline-teal btn-sm fw-bold">Masuk</a>
                        <a href="register.jsp" class="btn btn-teal btn-sm px-3">Daftar</a>
                    </div>
                    <% }%>
                </div>
            </div>
        </div>
    </nav>
</header>