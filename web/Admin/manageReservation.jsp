<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.*, Models.*, java.util.ArrayList, java.text.SimpleDateFormat"%>
<%@include file="../session.jsp" %>
<%
    if (!isLoggedIn || roleId != 1) { response.sendRedirect("../login.jsp"); return; }
    
    String search = request.getParameter("q"); 
    if (search == null) search = "";
    
    // Parameter Filter
    String startDate = request.getParameter("start_date");
    String endDate = request.getParameter("end_date");
    String drId = request.getParameter("doctor_id");
    String stFilter = request.getParameter("status_filter");

    // Load Data untuk Modals & Filter
    ArrayList<Doctor> doctors = new DoctorDAO().getAllDoctors(search);
    ArrayList<Patient> patients = new PatientDAO().getPatients("");
    ArrayList<Subsidiary> branches = new SubsidiaryDAO().get("");
    ArrayList<Services> services = new ServicesDAO().get("");
    ArrayList<Reservation> list = new ReservationDAO().getFilteredReservations(startDate, endDate, drId, stFilter);
    
    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy");
    SimpleDateFormat sdfVal = new SimpleDateFormat("yyyy-MM-dd");
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Kelola Reservasi - DentalFlow Admin</title>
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
        .badge-time { background-color: #e3f2fd; color: #1565c0; font-weight: 500; padding: 5px 10px; border-radius: 6px; }
        .action-btn { width: 32px; height: 32px; display: inline-flex; align-items: center; justify-content: center; border-radius: 6px; transition: 0.2s; text-decoration: none; }
        .btn-edit { background: #e3f2fd; color: #1976d2; }
        .btn-edit:hover { background: #1976d2; color: white; }
        .btn-delete { background: #ffebee; color: #d32f2f; }
        .btn-delete:hover { background: #d32f2f; color: white; }
    </style>
</head>
<body>

    <jsp:include page="navigation.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold" style="color: #0B666A">Kelola Reservasi</h3>
            </div>
            <button class="btn btn-primary bg-gradient border-0 px-4 py-2" 
                    data-bs-toggle="modal" data-bs-target="#addModal" 
                    style="background: var(--primary-teal); border-radius: 25px; box-shadow: 0 4px 10px rgba(58, 175, 169, 0.3);">
                <i class="bi bi-plus-lg me-2"></i> Tambah Reservasi
            </button>
        </div>

        <div class="card p-3 border-0 shadow-sm mb-4" style="border-radius:15px">
            <form action="" method="GET" class="row g-2">
                <div class="col-md-3">
                    <label class="small fw-bold text-muted">Rentang Tanggal</label>
                    <div class="input-group input-group-sm">
                        <input type="date" name="start_date" class="form-control" value="<%= startDate != null ? startDate : "" %>">
                        <span class="input-group-text">s/d</span>
                        <input type="date" name="end_date" class="form-control" value="<%= endDate != null ? endDate : "" %>">
                    </div>
                </div>
                <div class="col-md-3">
                    <label class="small fw-bold text-muted">Filter Dokter</label>
                    <select name="doctor_id" class="form-select form-select-sm">
                        <option value="0">Semua Dokter</option>
                        <% for(Doctor d : doctors) { %>
                            <option value="<%= d.getUserId() %>" <%= String.valueOf(d.getUserId()).equals(drId) ? "selected" : "" %>><%= d.getFullName() %></option>
                        <% } %>
                    </select>
                </div>
                <div class="col-md-3">
                    <label class="small fw-bold text-muted">Status</label>
                    <select name="status_filter" class="form-select form-select-sm">
                        <option value="All">Semua Status</option>
                        <option value="Pending" <%= "Pending".equals(stFilter) ? "selected" : "" %>>Pending</option>
                        <option value="Confirmed" <%= "Confirmed".equals(stFilter) ? "selected" : "" %>>Confirmed</option>
                        <option value="Completed" <%= "Completed".equals(stFilter) ? "selected" : "" %>>Completed</option>
                        <option value="Cancelled" <%= "Cancelled".equals(stFilter) ? "selected" : "" %>>Cancelled</option>
                    </select>
                </div>
                <div class="col-md-3 d-flex align-items-end gap-1">
                    <button type="submit" class="btn btn-primary btn-sm w-100" style="background:var(--primary-teal); border:none">Filter</button>
                    <a href="manageReservation.jsp" class="btn btn-light btn-sm border w-100">Reset</a>
                </div>
            </form>
        </div>

        <div class="card table-card">
            <div class="table-responsive">
                <table class="table table-hover mb-0 align-middle">
                    <thead>
                        <tr>
                            <th class="text-center" width="5%">No</th>
                            <th width="18%">Pasien</th>
                            <th width="18%">Layanan & Dokter</th>
                            <th width="15%">Cabang</th>
                            <th width="15%">Jadwal</th>
                            <th class="text-center" width="12%">Status</th>
                            <th class="text-center" width="10%">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% int no=1; if(list != null && !list.isEmpty()) { for(Reservation r : list) { %>
                        <tr>
                            <td class="text-center text-muted"><%= no++ %></td>
                            <td>
                                <div class="fw-bold text-dark"><%= r.getPatientName() %></div>
                                <div class="small text-muted"><i class="bi bi-telephone"></i> <%= r.getPhone() %></div>
                            </td>
                            <td>
                                <div class="fw-bold text-dark"><%= r.getServiceName() %></div>
                                <div class="small text-primary"><i class="bi bi-person-badge"></i><%= r.getDoctorName() %></div>
                            </td>
                            <td><span class="small"><%= r.getSubsidiaryName() %></span></td>
                            <td>
                                <div class="fw-bold small"><%= sdf.format(r.getReservationDate()) %></div>
                                <span class="badge-time"><i class="bi bi-clock"></i> <%= r.getReservationTime() %></span>
                            </td>
                            <td class="text-center">
                                <% 
                                    String cls = "bg-secondary";
                                    if(r.getStatus().equals("Pending")) cls="bg-warning text-dark";
                                    else if(r.getStatus().equals("Confirmed")) cls="bg-info";
                                    else if(r.getStatus().equals("Completed")) cls="bg-success";
                                    else if(r.getStatus().equals("Cancelled")) cls="bg-danger";
                                %>
                                <span class="badge <%= cls %>" style="min-width: 80px;"><%= r.getStatus() %></span>
                            </td>
                            <td class="text-center">
                                <div class="d-flex justify-content-center gap-1">
                                    <a href="#" class="action-btn btn-edit" 
                                       onclick="fillEditModal('<%= r.getReservationId() %>', '<%= r.getDoctorId() %>', '<%= r.getSubsidiaryId() %>', '<%= r.getServicesId() %>', '<%= sdfVal.format(r.getReservationDate()) %>', '<%= r.getReservationTime() %>', '<%= r.getStatus() %>', '<%= r.getNote() != null ? r.getNote().replace("'", "\\'") : "" %>')">
                                        <i class="bi bi-pencil-fill"></i>
                                    </a>
                                    <a href="reservationServlet?action=delete&id=<%= r.getReservationId() %>" class="action-btn btn-delete" onclick="return confirm('Hapus reservasi?')">
                                        <i class="bi bi-trash-fill"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <% } } else { %>
                        <tr><td colspan="7" class="text-center py-5 text-muted">Data tidak ditemukan.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="modal fade" id="addModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="reservationServlet" method="POST">
                    <input type="hidden" name="action" value="add">
                    <div class="modal-header border-0"><h5 class="fw-bold">Tambah Reservasi</h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
                    <div class="modal-body">
                        <div class="mb-3"><label class="small fw-bold">Pilih Pasien</label>
                            <select name="patient" class="form-select" required>
                                <% for(Patient p : patients) { %><option value="<%= p.getUserId() %>"><%= p.getFullName() %></option><% } %>
                            </select>
                        </div>
                        <div class="row g-2 mb-3">
                            <div class="col-6"><label class="small fw-bold">No. Telp</label><input type="text" name="phone" class="form-control" required></div>
                            <div class="col-6"><label class="small fw-bold">Email</label><input type="email" name="email" class="form-control" required></div>
                        </div>
                        <div class="mb-3"><label class="small fw-bold">Cabang</label>
                            <select name="branch" class="form-select" required>
                                <% for(Subsidiary b : branches) { %><option value="<%= b.getSubsidiaryId() %>"><%= b.getName() %></option><% } %>
                            </select>
                        </div>
                        <div class="mb-3"><label class="small fw-bold">Layanan</label>
                            <select name="service" class="form-select" required>
                                <% for(Services s : services) { %><option value="<%= s.getServicesId() %>"><%= s.getName() %></option><% } %>
                            </select>
                        </div>
                        <div class="mb-3"><label class="small fw-bold">Dokter</label>
                            <select name="doctor" class="form-select" required>
                                <% for(Doctor d : doctors) { %><option value="<%= d.getUserId() %>"><%= d.getFullName() %></option><% } %>
                            </select>
                        </div>
                        <div class="row g-2 mb-3">
                            <div class="col-6"><label class="small fw-bold">Tanggal</label><input type="date" name="date" class="form-control" required></div>
                            <div class="col-6"><label class="small fw-bold">Jam</label><input type="time" name="time" class="form-control" required></div>
                        </div>
                        <div class="mb-3"><label class="small fw-bold">Catatan</label><textarea name="notes" class="form-control" rows="2"></textarea></div>
                    </div>
                    <div class="modal-footer border-0"><button type="submit" class="btn btn-primary w-100" style="background:var(--primary-teal); border:none">Simpan Reservasi</button></div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="editModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="reservationServlet" method="POST">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" id="e_id">
                    <div class="modal-header border-0"><h5 class="fw-bold">Update Reservasi</h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
                    <div class="modal-body">
                        <div class="mb-3"><label class="small fw-bold">Status</label>
                            <select name="status" id="e_status" class="form-select">
                                <option value="Pending">Pending</option><option value="Confirmed">Confirmed</option><option value="Completed">Completed</option><option value="Cancelled">Cancelled</option>
                            </select>
                        </div>
                        <div class="mb-3"><label class="small fw-bold">Dokter</label>
                            <select name="doctor" id="e_doctor" class="form-select">
                                <% for(Doctor d : doctors) { %><option value="<%= d.getUserId() %>"><%= d.getFullName() %></option><% } %>
                            </select>
                        </div>
                        <div class="mb-3"><label class="small fw-bold">Cabang</label>
                            <select name="branch" id="e_branch" class="form-select">
                                <% for(Subsidiary b : branches) { %><option value="<%= b.getSubsidiaryId() %>"><%= b.getName() %></option><% } %>
                            </select>
                        </div>
                        <div class="mb-3"><label class="small fw-bold">Layanan</label>
                            <select name="service" id="e_service" class="form-select">
                                <% for(Services s : services) { %><option value="<%= s.getServicesId() %>"><%= s.getName() %></option><% } %>
                            </select>
                        </div>
                        <div class="row g-2 mb-3">
                            <div class="col-6"><label class="small fw-bold">Tanggal</label><input type="date" name="date" id="e_date" class="form-control"></div>
                            <div class="col-6"><label class="small fw-bold">Jam</label><input type="time" name="time" id="e_time" class="form-control"></div>
                        </div>
                        <div class="mb-3"><label class="small fw-bold">Catatan</label><textarea name="notes" id="e_notes" class="form-control" rows="2"></textarea></div>
                    </div>
                    <div class="modal-footer border-0"><button type="submit" class="btn btn-primary w-100" style="background:var(--primary-teal); border:none">Simpan Perubahan</button></div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function fillEditModal(id, doc, br, ser, date, time, status, notes) {
            document.getElementById('e_id').value = id;
            document.getElementById('e_doctor').value = doc;
            document.getElementById('e_branch').value = br;
            document.getElementById('e_service').value = ser;
            document.getElementById('e_date').value = date;
            document.getElementById('e_time').value = time;
            document.getElementById('e_status').value = status;
            document.getElementById('e_notes').value = notes;
            new bootstrap.Modal(document.getElementById('editModal')).show();
        }
    </script>
</body>
</html>