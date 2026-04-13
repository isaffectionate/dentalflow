<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.FeedbackDAO, Models.Feedback, java.util.ArrayList, java.text.SimpleDateFormat"%>
<%@include file="../session.jsp" %>
<%
    // Validasi Admin
    if (!isLoggedIn || roleId != 1) { 
        response.sendRedirect("../login.jsp?error=unauthorized");
        return;
    }
    
    // 1. AMBIL PARAMETER FILTER
    String search = request.getParameter("q");
    String startDate = request.getParameter("start_date");
    String endDate = request.getParameter("end_date");

    // 2. AMBIL DATA DARI DAO (Gunakan 3 parameter)
    ArrayList<Feedback> list = new FeedbackDAO().getAllFeedback(search, startDate, endDate);
    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, HH:mm");
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Feedback & Ulasan - DentalFlow Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root { --primary-teal: #3aafa9; --dark-teal: #1a4a4a; --light-bg: #f4f7f6; }
        body { background-color: var(--light-bg); font-family: 'Poppins', sans-serif; display: flex; min-height: 100vh; }
        .main-content { flex: 1; margin-left: 260px; padding: 30px; }
        .table-card { background: white; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); border: none; overflow: hidden; }
        .table thead th { background-color: #f8f9fa; color: #666; font-weight: 600; border-bottom: 2px solid #eee; padding: 15px; font-size: 0.9rem; }
        .table tbody td { padding: 15px; vertical-align: middle; color: #444; font-size: 0.9rem; }
        .img-avatar { width: 35px; height: 35px; border-radius: 50%; object-fit: cover; border: 1px solid #eee; margin-right: 10px; }
        .rating-star { color: #ffc107; font-size: 0.9rem; }
        .text-review { font-style: italic; color: #555; background: #fafafa; padding: 8px 12px; border-radius: 8px; border-left: 3px solid var(--primary-teal); }
    </style>
</head>
<body>

    <jsp:include page="navigation.jsp" />

    <div class="main-content">
        
        <div class="row align-items-center mb-4">
            <div class="col-md-3">
                <h3 class="fw-bold mb-0" style="color: #0B666A">Feedback Pasien</h3>
            </div>

            <div class="col-md-7">
                <form action="" method="GET" class="row g-2 justify-content-center">
                    <div class="col-md-5">
                        <div class="input-group shadow-sm">
                            <span class="input-group-text bg-white border-end-0"><i class="bi bi-search"></i></span>
                            <input type="text" name="q" class="form-control border-start-0" placeholder="Cari ulasan..." value="<%= (search != null) ? search : "" %>">
                        </div>
                    </div>
                    <div class="col-md-5">
                        <div class="input-group shadow-sm">
                            <input type="date" name="start_date" class="form-control" value="<%= (startDate != null) ? startDate : "" %>" title="Mulai">
                            <span class="input-group-text bg-light border-0 px-2">-</span>
                            <input type="date" name="end_date" class="form-control" value="<%= (endDate != null) ? endDate : "" %>" title="Selesai">
                        </div>
                    </div>
                    <div class="col-md-2">
                        <button class="btn btn-primary w-100 shadow-sm" type="submit" style="background: var(--primary-teal); border:none">
                            Filter
                        </button>
                    </div>
                </form>
            </div>

            <div class="col-md-2 text-end">
                </div>
        </div>

        <div class="card table-card">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th class="text-center" width="5%">No</th>
                            <th width="20%">Pasien</th>
                            <th width="15%">Dokter</th>
                            <th width="15%">Rating</th>
                            <th width="30%">Ulasan</th>
                            <th width="15%" class="text-end">Tanggal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        int no = 1;
                        if(list != null && !list.isEmpty()) {
                            for(Feedback f : list) {
                                if (f == null) continue;
                        %>
                        <tr>
                            <td class="text-center text-muted"><%= no++ %></td>
                            <td>
                                <div class="d-flex align-items-center">
                                    <% if(f.getPatientImage() != null && !f.getPatientImage().isEmpty()) { %>
                                        <img src="../<%= f.getPatientImage() %>" class="img-avatar">
                                    <% } else { %>
                                        <div class="img-avatar bg-light d-flex align-items-center justify-content-center text-muted"><i class="bi bi-person"></i></div>
                                    <% } %>
                                    <span class="fw-medium"><%= f.getPatientName() %></span>
                                </div>
                            </td>
                            <td>Dr. <%= f.getDoctorName() %></td>
                            <td>
                                <div>
                                    <% for(int i=1; i<=5; i++) { 
                                        if(i <= f.getRating()) { %>
                                            <i class="bi bi-star-fill rating-star"></i>
                                        <% } else { %>
                                            <i class="bi bi-star rating-star text-muted opacity-25"></i>
                                        <% } } %>
                                </div>
                                <small class="text-muted"><%= f.getRating() %>/5.0</small>
                            </td>
                            <td>
                                <div class="text-review">
                                    "<%= f.getNote() %>"
                                </div>
                            </td>
                            <td class="text-end text-muted small">
                                <%= (f.getCreatedAt() != null) ? sdf.format(f.getCreatedAt()) : "-" %>
                            </td>
                        </tr>
                        <% } } else { %>
                        <tr>
                            <td colspan="6" class="text-center py-5">
                                <i class="bi bi-chat-square-text display-6 d-block mb-3 opacity-25"></i>
                                <p class="text-muted">Data tidak ditemukan untuk kriteria tersebut.</p>
                                <a href="manageFeedback.jsp" class="btn btn-sm btn-link text-decoration-none">Reset Filter</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>