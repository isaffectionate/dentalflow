<%@page pageEncoding="UTF-8"%>
<%
    // Logika untuk menentukan menu aktif
    String activeMenu = (String) request.getAttribute("activeMenu");
    String uri = request.getRequestURI();
    String pageName = uri.substring(uri.lastIndexOf("/") + 1);

    // Default dashboard jika kosong
    if (pageName.isEmpty())
        pageName = "index.jsp";
%>
<style>
    :root {
        --primary-teal: #3aafa9;
        --dark-teal: #0B666A;
        --light-bg: #f4f7f6;
    }

    body {
        display: flex;
        min-height: 100vh;
        background-color: var(--light-bg);
        font-family: 'Poppins', sans-serif;
    }

    /* --- SIDEBAR --- */
    .sidebar {
        width: 260px;
        background: var(--dark-teal);
        color: white;
        position: fixed;
        height: 100vh;
        display: flex;
        flex-direction: column;
        padding: 20px 0;
        z-index: 100;
    }
    .sidebar-logo {
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
        border-bottom: 1px solid rgba(255,255,255,0.1);
        margin-bottom: 20px;
    }

    .sidebar-logo img {
        max-width: 170px;
        height: auto;
        display: block;
    }

    .sidebar a {
        color: rgba(255,255,255,0.8);
        text-decoration: none;
        padding: 15px 25px;
        display: flex;
        align-items: center;
        transition: 0.3s;
        font-weight: 500;
    }
    .sidebar a:hover, .sidebar a.active {
        background: var(--primary-teal);
        color: white;
        border-left: 5px solid white;
    }
    .logout-link {
        margin-top: auto; /* Mendorong ke bawah */
        border-top: 1px solid rgba(255,255,255,0.1);
    }
    .logout-link a:hover {
        background-color: #dc3545 !important;
        border-left: 5px solid white;
    }
    /* Contoh styling untuk menu yang aktif */
    .nav-link.active {
        background-color: rgba(255, 255, 255, 0.2); /* Memberi warna background transparan */
        border-left: 4px solid #fff; /* Memberi garis di sebelah kiri */
        font-weight: 600;
    }
    i {
        padding-right: 8px;
    }
</style>

<div class="sidebar">
    <div class="sidebar-logo">
        <img src="../asset/images/logo_horizontal.png" alt="DentalFlow Logo" onerror="this.src='../asset/images/logo.png'"> 
    </div>
    <a href="index.jsp" class="nav-link <%= "index".equals(activeMenu) ? "active" : ""%>">
        <i class="bi bi-grid-fill"></i> Dashboard
    </a>

    <a href="manageStore.jsp" class="nav-link <%= "store".equals(activeMenu) ? "active" : ""%>">
        <i class="bi bi-gear-fill"></i> Setting Store
    </a>
    <div class="logout-link">
        <a href="../logout.jsp"><i class="bi bi-box-arrow-right me-3"></i> Logout</a>
    </div>
</div>