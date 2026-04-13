<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.PatientDAO, Models.Patient, java.util.ArrayList, java.text.SimpleDateFormat"%>
<%@include file="../session.jsp" %>
<%
    if (!isLoggedIn || roleId != 1) { 
        response.sendRedirect("../login.jsp?error=unauthorized");
        return;
    }
    
    // 1. LOGIC SEARCH
    String search = request.getParameter("q");
    if (search == null) search = "";

    // 2. Gunakan method getPatients(search)
    ArrayList<Patient> list = new PatientDAO().getPatients(search);
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Kelola Pasien - DentalFlow Admin</title>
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
        .img-avatar { width: 40px; height: 40px; border-radius: 50%; object-fit: cover; border: 1px solid #ddd; }
        .action-btn { width: 32px; height: 32px; display: inline-flex; align-items: center; justify-content: center; border-radius: 6px; text-decoration: none; transition: 0.2s; }
        .btn-edit { background: #e3f2fd; color: #1976d2; }
        .btn-edit:hover { background: #1976d2; color: white; }
        .btn-delete { background: #ffebee; color: #d32f2f; }
        .btn-delete:hover { background: #d32f2f; color: white; }
    </style>
</head>
<body>

    <jsp:include page="navigation.jsp" />

    <div class="main-content">
        
        <div class="row align-items-center mb-4">
            <div class="col-md-4">
                <h3 class="fw-bold" style="color: #0B666A">Data Pasien</h3>
            </div>

            <div class="col-md-4">
                <form action="" method="GET">
                    <div class="input-group shadow-sm" style="border-radius: 25px; overflow: hidden;">
                        <span class="input-group-text bg-white border-end-0 ps-3">
                            <i class="bi bi-search text-muted"></i>
                        </span>
                        <input type="text" name="q" class="form-control border-start-0 ps-0" 
                               placeholder="Cari nama, email, atau HP..." 
                               value="<%= search %>" 
                               style="box-shadow: none;">
                        <button class="btn btn-primary" type="submit" style="background: var(--primary-teal); border:none; padding-left: 20px; padding-right: 20px;">
                            Cari
                        </button>
                    </div>
                </form>
            </div>

            <div class="col-md-4 text-end">
                <button class="btn btn-primary bg-gradient border-0 px-4 py-2" 
                        data-bs-toggle="modal" data-bs-target="#addModal" 
                        style="background: var(--primary-teal); border-radius: 25px; box-shadow: 0 4px 10px rgba(58, 175, 169, 0.3);">
                    <i class="bi bi-person-plus-fill me-2"></i> Tambah Pasien
                </button>
            </div>
        </div>

        <%-- Handling Alert --%>
        <% if(request.getParameter("status") != null) { 
            String msg = "Aksi berhasil dilakukan!";
            String type = "success";
            if("failed".equals(request.getParameter("status"))) {
                msg = "Gagal menyimpan data."; type = "danger";
            } else if("error_system".equals(request.getParameter("status"))) {
                msg = "Terjadi kesalahan sistem."; type = "danger";
            }
        %>
            <div class="alert alert-<%= type %> alert-dismissible fade show">
                <%= msg %> <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <div class="card table-card">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th class="text-center">No</th>
                            <th>Profil</th>
                            <th>Nama Lengkap</th>
                            <th>Gender</th>
                            <th>Email</th>
                            <th>No. Telepon</th>
                            <th>Tgl Lahir</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        int no = 1;
                        if(list != null && !list.isEmpty()) {
                            for(Patient p : list) {
                                if (p == null) continue;
                        %>
                        <tr>
                            <td class="text-center"><%= no++ %></td>
                            <td>
                                <% if(p.getImagePath() != null && !p.getImagePath().isEmpty()) { %>
                                    <img src="../<%= p.getImagePath() %>" class="img-avatar">
                                <% } else { %>
                                    <img src="../asset/images/default-profile.png" class="img-avatar" style="opacity:0.5">
                                <% } %>
                            </td>
                            <td class="fw-bold text-dark"><%= p.getFullName() %></td>
                            <td><%= (p.getGender().equalsIgnoreCase("L") ? "Laki-laki" : "Perempuan") %></td>
                            <td><%= p.getEmail() %></td>
                            <td><%= p.getPhone() %></td>
                            <td><%= (p.getBirthDate() != null) ? sdf.format(p.getBirthDate()) : "-" %></td>
                            <td class="text-center">
                                <div class="d-flex justify-content-center gap-1">
                                    <a href="#" class="action-btn btn-edit" 
                                       data-bs-toggle="modal" data-bs-target="#editModal"
                                       onclick="fillEditModal(
                                           '<%= p.getUserId() %>', 
                                           '<%= p.getFullName() %>', 
                                           '<%= p.getEmail() %>', 
                                           '<%= p.getPhone() %>', 
                                           '<%= p.getGender() %>',
                                           '<%= (p.getBirthDate() != null) ? sdf.format(p.getBirthDate()) : "" %>',
                                           '<%= (p.getImagePath() != null) ? p.getImagePath() : "" %>'
                                       )">
                                        <i class="bi bi-pencil-fill"></i>
                                    </a>
                                    <a href="patientServlet?action=delete&id=<%= p.getUserId() %>" 
                                       class="action-btn btn-delete" 
                                       onclick="return confirm('Hapus akun pasien <%= p.getFullName() %>?');">
                                        <i class="bi bi-trash-fill"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <% } } else { %>
                        <tr>
                            <td colspan="8" class="text-center py-5 text-muted">
                                <i class="bi bi-search display-6 d-block mb-3 opacity-50"></i>
                                <% if (!search.isEmpty()) { %>
                                    Tidak ditemukan pasien dengan kata kunci "<b><%= search %></b>".
                                <% } else { %>
                                    Belum ada data pasien.
                                <% } %>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="modal fade" id="addModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <form action="patientServlet" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="action" value="add">
                    <div class="modal-header">
                        <h5 class="modal-title fw-bold">Registrasi Pasien Baru</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 mb-3"><label>Nama Lengkap</label><input type="text" name="full_name" class="form-control" required></div>
                            <div class="col-md-6 mb-3"><label>Email</label><input type="email" name="email" class="form-control" required></div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3"><label>Password</label><input type="password" name="password" class="form-control" required></div>
                            <div class="col-md-6 mb-3"><label>No. Telepon</label><input type="text" name="phone" class="form-control" required></div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label>Gender</label>
                                <select name="gender" class="form-select">
                                    <option value="L">Laki-laki</option>
                                    <option value="P">Perempuan</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3"><label>Tgl Lahir</label><input type="date" name="birth_date" class="form-control" required></div>
                        </div>
                        <div class="mb-3"><label>Foto Profil</label><input type="file" name="image" class="form-control" accept="image/*"></div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-light" data-bs-dismiss="modal">Batal</button>
                        <button type="submit" class="btn btn-primary text-white" style="background: var(--primary-teal); border:none">Simpan</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="editModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <form action="patientServlet" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" id="edit_id">
                    <input type="hidden" name="old_image" id="edit_old_image">
                    
                    <div class="modal-header">
                        <h5 class="modal-title fw-bold">Edit Data Pasien</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 mb-3"><label>Nama Lengkap</label><input type="text" name="full_name" id="edit_name" class="form-control" required></div>
                            <div class="col-md-6 mb-3"><label>Email</label><input type="email" name="email" id="edit_email" class="form-control" readonly style="background: #f0f0f0;"></div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3"><label>No. Telepon</label><input type="text" name="phone" id="edit_phone" class="form-control" required></div>
                            <div class="col-md-6 mb-3"><label>Tgl Lahir</label><input type="date" name="birth_date" id="edit_dob" class="form-control" required></div>
                        </div>
                        <div class="mb-3">
                            <label>Gender</label>
                            <select name="gender" id="edit_gender" class="form-select">
                                <option value="L">Laki-laki</option>
                                <option value="P">Perempuan</option>
                            </select>
                        </div>
                        <div class="mb-3 bg-light p-2 rounded border">
                            <label class="small fw-bold">Update Foto</label>
                            <input type="file" name="image" class="form-control form-control-sm" accept="image/*">
                            <small class="text-muted">Biarkan kosong jika tidak diubah.</small>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-light" data-bs-dismiss="modal">Batal</button>
                        <button type="submit" class="btn btn-primary text-white" style="background: var(--primary-teal); border:none">Simpan Perubahan</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function fillEditModal(id, name, email, phone, gender, dob, img) {
            document.getElementById('edit_id').value = id;
            document.getElementById('edit_name').value = name;
            document.getElementById('edit_email').value = email;
            document.getElementById('edit_phone').value = phone;
            document.getElementById('edit_gender').value = gender;
            document.getElementById('edit_dob').value = dob;
            document.getElementById('edit_old_image').value = img;
        }
    </script>
</body>
</html>