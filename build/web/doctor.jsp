<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Models.Doctor, java.util.ArrayList"%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Doctors - DentalFlow</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

        <style>
            :root {
                --primary-teal: #3aafa9;
                --primary-teal-hover: #2b8c86;
                --custom-teal: #35A29F;
                --dark-teal: #0b5c5e;
                --light-bg: #f9fbfb;
                --text-grey: #666;
            }

            body {
                font-family: 'Poppins', sans-serif;
                background-color: var(--light-bg);
                padding-top: 60px;
            }

            .doctor-banner {
                background-color: var(--primary-teal);
                color: white;
                padding: 60px 0;
                text-align: center;
                margin-bottom: 0;
            }

            .filter-container {
                background: white;
                padding: 30px;
                border-radius: 15px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.08);
                margin-top: -40px;
                position: relative;
                z-index: 10;
            }

            .btn-teal {
                background-color: var(--custom-teal);
                color: white;
                border-radius: 8px;
                padding: 10px 20px;
                transition: 0.3s;
            }

            .btn-teal:hover {
                background-color: var(--primary-teal-hover);
                color: white;
            }

            .doctor-card {
                background: white;
                border-radius: 12px;
                overflow: hidden;
                border: 1px solid #eee;
                transition: transform 0.3s, box-shadow 0.3s;
                height: 100%;
                display: flex;
                flex-direction: column;
            }

            .doctor-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            }

            .doctor-img-wrapper {
                height: 220px;
                background-color: #f0f0f0;
                display: flex;
                align-items: center;
                justify-content: center;
                overflow: hidden;
            }

            .doctor-img-wrapper img {
                width: 100%;
                height: 100%;
                object-fit: cover;
            }

            .doctor-info {
                padding: 20px;
                text-align: center;
                flex-grow: 1;
            }

            .doctor-name {
                font-weight: 600;
                font-size: 1.1rem;
                color: var(--dark-teal);
                margin-bottom: 5px;
            }

            .doctor-specialist {
                color: var(--primary-teal);
                font-size: 0.9rem;
                font-weight: 500;
                margin-bottom: 10px;
            }

            .doctor-meta {
                font-size: 0.8rem;
                color: var(--text-grey);
                margin-bottom: 15px;
            }

            .read-more-link {
                text-decoration: none;
                color: var(--primary-teal);
                font-weight: 600;
                font-size: 0.85rem;
            }

            .pagination-dot {
                width: 12px;
                height: 12px;
                background-color: #ddd;
                border-radius: 50%;
                display: inline-block;
                transition: 0.3s;
            }

            .pagination-dot.active {
                background-color: var(--primary-teal);
                width: 30px;
                border-radius: 10px;
            }

            .site-footer {
                background-color: var(--dark-teal);
                color: #ccc;
                padding: 40px 0;
                margin-top: 60px;
            }
        </style>
    </head>
    <body>

        <jsp:include page="header.jsp" />

        <div class="doctor-banner">
            <div class="container">
                <h1 class="fw-bold">Meet Our Doctors</h1>
                <p class="opacity-75">Temukan dokter gigi terbaik untuk perawatan kesehatan gigi Anda.</p>
            </div>
        </div>

        <div class="container mb-5">
            <div class="filter-container">
                <form action="doctors" method="GET" class="row g-3">
                    <div class="col-lg-4 col-md-12">
                        <label class="form-label small fw-bold">Cari Nama</label>
                        <div class="input-group">
                            <span class="input-group-text bg-white border-end-0"><i class="bi bi-search text-muted"></i></span>
                            <input type="text" name="q" class="form-control border-start-0" placeholder="Contoh: Dr. Budi" 
                                   value="<%= (request.getAttribute("search") != null) ? request.getAttribute("search") : "" %>">
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label class="form-label small fw-bold">Spesialisasi</label>
                        <select name="specialty" class="form-select">
                            <option value="">Semua Spesialisasi</option>
                            <option value="Dokter Gigi Umum" <%= "Dokter Gigi Umum".equals(request.getAttribute("specialty")) ? "selected" : "" %>>Dokter Gigi Umum</option>
                            <option value="Spesialis Ortodonti" <%= "Spesialis Ortodonti".equals(request.getAttribute("specialty")) ? "selected" : "" %>>Spesialis Ortodonti</option>
                            <option value="Spesialis Konservasi Gigi" <%= "Spesialis Konservasi Gigi".equals(request.getAttribute("specialty")) ? "selected" : "" %>>Spesialis Konservasi Gigi</option>
                        </select>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <label class="form-label small fw-bold">Lokasi Cabang</label>
                        <select name="location" class="form-select">
                            <option value="0">Semua Cabang</option>
                            <option value="1" <%= "1".equals(request.getAttribute("location")) ? "selected" : "" %>>Cabang Jakarta</option>
                            <option value="2" <%= "2".equals(request.getAttribute("location")) ? "selected" : "" %>>Cabang Bandung</option>
                        </select>
                    </div>
                    <div class="col-lg-2 col-md-12 d-flex align-items-end">
                        <button type="submit" class="btn btn-teal w-100">Filter</button>
                    </div>
                </form>
            </div>
        </div>

        <div class="container">
            <div class="row g-4">
                <%
                    ArrayList<Doctor> doctors = (ArrayList<Doctor>) request.getAttribute("doctors");
                    if (doctors != null && !doctors.isEmpty()) {
                        for (Doctor doc : doctors) {
                %>
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="doctor-card">
                        <div class="doctor-img-wrapper">
                            <% if (doc.getImagePath() != null && !doc.getImagePath().isEmpty()) { %>
                            <img src="<%= doc.getImagePath() %>" alt="<%= doc.getFullName() %>">
                            <% } else { %>
                            <i class="bi bi-person-circle display-4 text-muted"></i>
                            <% } %>
                        </div>
                        <div class="doctor-info">
                            <div class="doctor-name"><%= doc.getFullName() %></div>
                            <div class="doctor-specialist"><%= doc.getSpecialist() %></div>
                            <div class="doctor-meta">
                                <i class="bi bi-geo-alt-fill me-1"></i> Cabang ID: <%= doc.getSubsidiaryId() %>
                            </div>
                            <a href="doctor-detail.jsp?id=<%= doc.getUserId() %>" class="read-more-link">
                                DETAIL PROFIL <i class="bi bi-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                <div class="col-12 text-center py-5">
                    <img src="asset/images/no-results.png" alt="Tidak ditemukan" style="width: 150px; opacity: 0.5;">
                    <p class="text-muted mt-3">Maaf, dokter yang Anda cari tidak ditemukan.</p>
                    <a href="doctors" class="btn btn-outline-secondary btn-sm">Reset Filter</a>
                </div>
                <% } %>
            </div>

            <%-- Pagination --%>
            <%
                Integer totalPages = (Integer) request.getAttribute("totalPages");
                Integer currentPage = (Integer) request.getAttribute("currentPage");
                String q = (String) request.getAttribute("search");
                String sp = (String) request.getAttribute("specialty");
                String loc = (String) request.getAttribute("location");
                
                if (totalPages != null && totalPages > 1) {
            %>
            <div class="d-flex justify-content-center gap-2 mt-5">
                <% for (int i = 1; i <= totalPages; i++) { 
                    String url = "doctors?page=" + i;
                    if (q != null) url += "&q=" + q;
                    if (sp != null) url += "&specialty=" + sp;
                    if (loc != null) url += "&location=" + loc;
                %>
                <a href="<%= url %>" class="pagination-dot <%= (currentPage != null && currentPage == i) ? "active" : "" %>"></a>
                <% } %>
            </div>
            <% } %>
        </div>

        <footer class="site-footer mt-auto">
            <div class="container text-center">
                <div class="mb-3">
                    <a href="#" class="text-decoration-none text-white-50 mx-2">Contact</a>
                    <a href="#" class="text-decoration-none text-white-50 mx-2">About</a>
                    <a href="#" class="text-decoration-none text-white-50 mx-2">Terms</a>
                </div>
                <div class="small opacity-50">&copy; 2025 DentalFlow - All rights reserved</div>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>