<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.DoctorDAO, DAO.SubsidiaryDAO, Models.Doctor, Models.Subsidiary, java.util.ArrayList, java.text.SimpleDateFormat"%>
<%@include file="../session.jsp" %>
<%    if (!isLoggedIn || roleId != 1) {
        response.sendRedirect("../login.jsp?error=unauthorized");
        return;
    }
    // 1. Ambil parameter search
    String search = request.getParameter("q");
    if (search == null) {
        search = "";
    }

    // 2. Panggil DAO dengan parameter search
    ArrayList<Doctor> list = new DoctorDAO().getAllDoctors(search);
    ArrayList<Subsidiary> subsidiaries = new SubsidiaryDAO().get("");
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <title>Kelola Dokter - DentalFlow Admin</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary-teal: #3aafa9;
                --dark-teal: #1a4a4a;
                --light-bg: #f4f7f6;
            }
            body {
                background-color: var(--light-bg);
                font-family: 'Poppins', sans-serif;
                display: flex;
                min-height: 100vh;
            }
            .main-content {
                flex: 1;
                margin-left: 260px;
                padding: 30px;
            }
            .table-card {
                background: white;
                border-radius: 12px;
                box-shadow: 0 4px 20px rgba(0,0,0,0.05);
                border: none;
                overflow: hidden;
            }
            .table thead th {
                background-color: #f8f9fa;
                color: #666;
                font-weight: 600;
                border-bottom: 2px solid #eee;
                padding: 15px;
                font-size: 0.9rem;
            }
            .table tbody td {
                padding: 15px;
                vertical-align: middle;
                color: #444;
                font-size: 0.9rem;
            }
            .img-avatar {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                object-fit: cover;
                border: 1px solid #ddd;
            }
            .action-btn {
                width: 32px;
                height: 32px;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                border-radius: 6px;
                text-decoration: none;
                transition: 0.2s;
            }
            .btn-edit {
                background: #e3f2fd;
                color: #1976d2;
            }
            .btn-edit:hover {
                background: #1976d2;
                color: white;
            }
            .btn-delete {
                background: #ffebee;
                color: #d32f2f;
            }
            .btn-delete:hover {
                background: #d32f2f;
                color: white;
            }
        </style>
    </head>
    <body>

        <jsp:include page="navigation.jsp" />

        <div class="main-content">
            <div class="row align-items-center mb-4">
                <div class="col-md-3">
                    <h3 class="fw-bold mb-0" style="color: #0B666A">Kelola Dokter</h3>
                </div>

                <div class="col-md-6">
                    <form action="" method="GET">
                        <div class="input-group shadow-sm" style="border-radius: 25px; overflow: hidden;">
                            <span class="input-group-text bg-white border-end-0 ps-3">
                                <i class="bi bi-search text-muted"></i>
                            </span>
                            <input type="text" name="q" class="form-control border-start-0 ps-0" 
                                   placeholder="Cari nama, email, atau spesialis..." 
                                   value="<%= search%>" 
                                   style="box-shadow: none;">
                            <button class="btn btn-primary" type="submit" style="background: var(--primary-teal); border:none; padding-left: 20px; padding-right: 20px;">
                                Cari
                            </button>
                        </div>
                    </form>
                </div>

                <div class="col-md-3 text-end">
                    <button class="btn btn-primary bg-gradient border-0 px-4 py-2" 
                            data-bs-toggle="modal" data-bs-target="#addModal" 
                            style="background: var(--primary-teal); border-radius: 25px; box-shadow: 0 4px 10px rgba(58, 175, 169, 0.3);">
                        <i class="bi bi-plus-lg me-2"></i> Tambah Dokter
                    </button>
                </div>
            </div>

            <%-- Handling Alert --%>
            <%
                String status = request.getParameter("status");
                if (status != null) {
                    if (status.contains("success") || status.contains("updated") || status.contains("deleted")) {
            %>
            <div class="alert alert-success alert-dismissible fade show">
                Aksi berhasil dilakukan! <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } else {%>
            <div class="alert alert-danger alert-dismissible fade show">
                <strong>Gagal!</strong> Terjadi kesalahan: <%= status%>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% }
                } %>

            <div class="card table-card">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th class="text-center">No</th>
                                <th>Profil</th>
                                <th>Nama Dokter</th>
                                <th>Spesialis</th>
                                <th>Cabang</th>
                                <th class="text-center">Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int no = 1;
                                if (list != null && !list.isEmpty()) {
                                    for (Doctor d : list) {
                                        if (d == null) {
                                            continue;
                                        }

                                        // LOGIC CARI NAMA CABANG DARI LIST SUBSIDIARIES
                                        String namaCabang = "Tidak Ada";
                                        if (subsidiaries != null) {
                                            for (Subsidiary s : subsidiaries) {
                                                if (s.getSubsidiaryId() == d.getSubsidiaryId()) {
                                                    namaCabang = s.getName();
                                                    break;
                                                }
                                            }
                                        }
                            %>
                            <tr>
                                <td class="text-center"><%= no++%></td>
                                <td>
                                    <% if (d.getImagePath() != null && !d.getImagePath().isEmpty()) {%>
                                    <img src="../<%= d.getImagePath()%>" class="img-avatar">
                                    <% } else { %>
                                    <img src="../asset/images/default-profile.png" class="img-avatar" style="opacity:0.5">
                                    <% }%>
                                </td>
                                <td class="fw-bold text-dark"><%= d.getFullName()%></td>
                                <td><span class="badge bg-info bg-opacity-10 text-info"><%= d.getSpecialist()%></span></td>
                                <td><span class="badge bg-success bg-opacity-75"><i class="bi bi-geo-alt-fill me-1"></i> <%= namaCabang%></span></td>

                                <td class="text-center">
                                    <div class="d-flex justify-content-center gap-1">
                                        <a href="#" class="action-btn btn-edit" 
                                           data-bs-toggle="modal" data-bs-target="#editModal"
                                           onclick="fillEditModal(
                                                           '<%= d.getUserId()%>',
                                                           '<%= d.getFullName()%>',
                                                           '<%= d.getEmail()%>',
                                                           '<%= d.getGender()%>',
                                                           '<%= (d.getBirthDate() != null) ? sdf.format(d.getBirthDate()) : ""%>',
                                                           '<%= d.getSpecialist()%>',
                                                           '<%= d.getSubsidiaryId()%>',
                                                           '<%= d.getDescription() != null ? d.getDescription().replace("'", "\\'").replace("\n", " ") : ""%>',
                                                           '<%= (d.getImagePath() != null) ? d.getImagePath() : ""%>',
                                                           '<%= (d.getPhone() != null) ? d.getPhone() : ""%>'
                                                           )">
                                            <i class="bi bi-pencil-fill"></i>
                                        </a>
                                        <a href="doctorAdminServlet?action=delete&id=<%= d.getUserId()%>" 
                                           class="action-btn btn-delete" 
                                           onclick="return confirm('Hapus dokter <%= d.getFullName()%>?');">
                                            <i class="bi bi-trash-fill"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <% }
                            } else { %>
                            <tr><td colspan="6" class="text-center py-5 text-muted">Belum ada data dokter.</td></tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="modal fade" id="addModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <form action="doctorAdminServlet" method="POST" enctype="multipart/form-data">
                        <%-- PENTING: Tambahkan hidden input action --%>
                        <input type="hidden" name="action" value="add">

                        <div class="modal-header">
                            <h5 class="modal-title fw-bold">Tambah Dokter Baru</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <h6 class="fw-bold text-primary mb-3">Informasi Akun</h6>
                            <div class="row">
                                <div class="col-md-6 mb-3"><label>Nama Lengkap & Gelar</label><input type="text" name="full_name" class="form-control" required></div>
                                <div class="col-md-6 mb-3"><label>Email Login</label><input type="email" name="email" class="form-control" required></div>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3"><label>Password</label><input type="password" name="password" class="form-control" required></div>
                                <div class="col-md-6 mb-3">
                                    <label>Gender</label>
                                    <select name="gender" class="form-select">
                                        <option value="L">Laki-laki</option>
                                        <option value="P">Perempuan</option>
                                    </select>
                                </div>
                            </div>
                            <div class="mb-3"><label>Tgl Lahir</label><input type="date" name="birth_date" class="form-control" required></div>

                            <hr>
                            <h6 class="fw-bold text-primary mb-3">Informasi Profesi</h6>
                            <div class="row">
                                <div class="col-md-6 mb-3"><label>Spesialisasi</label><input type="text" name="specialist" class="form-control" placeholder="Cth: Ortodontis" required></div>
                                <div class="col-md-6 mb-3">
                                    <label>Lokasi Cabang</label>
                                    <select name="subsidiary_id" class="form-select" required>
                                        <% for (Subsidiary s : subsidiaries) {%>
                                        <option value="<%= s.getSubsidiaryId()%>"><%= s.getName()%></option>
                                        <% } %>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label>Telepon</label>
                                <input type="text" name="phone" class="form-control" required placeholder="08xxxx">
                            </div>
                            <div class="mb-3"><label>Deskripsi Singkat</label><textarea name="description" class="form-control" rows="2"></textarea></div>
                            <div class="mb-3"><label>Foto Dokter</label><input type="file" name="image" class="form-control" accept="image/*"></div>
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
                    <form action="doctorAdminServlet" method="POST" enctype="multipart/form-data">
                        <%-- PENTING: Tambahkan hidden input action --%>
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" id="edit_id">
                        <input type="hidden" name="old_image" id="edit_old_image">

                        <div class="modal-header">
                            <h5 class="modal-title fw-bold">Edit Data Dokter</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="row">
                                <div class="col-md-6 mb-3"><label>Nama Lengkap</label><input type="text" name="full_name" id="edit_name" class="form-control" required></div>
                                <div class="col-md-6 mb-3"><label>Email</label><input type="email" name="email" id="edit_email" class="form-control" readonly style="background: #f0f0f0;"></div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3"><label>Spesialisasi</label><input type="text" name="specialist" id="edit_specialist" class="form-control" required></div>
                                <div class="col-md-6 mb-3">
                                    <label>Lokasi Cabang</label>
                                    <select name="subsidiary_id" id="edit_subsidiary" class="form-select" required>
                                        <% for (Subsidiary s : subsidiaries) {%>
                                        <option value="<%= s.getSubsidiaryId()%>"><%= s.getName()%></option>
                                        <% }%>
                                    </select>
                                </div>
                            </div>
                            <div class="mb-3"><label>Deskripsi</label><textarea name="description" id="edit_desc" class="form-control" rows="2"></textarea></div>
                            <div class="row">
                                <div class="col-6 mb-3">
                                    <label>Gender</label>
                                    <select name="gender" id="edit_gender" class="form-select">
                                        <option value="L">Laki-laki</option>
                                        <option value="P">Perempuan</option>
                                    </select>
                                </div>
                                <div class="col-6 mb-3"><label>Tgl Lahir</label><input type="date" name="birth_date" id="edit_dob" class="form-control" required></div>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label>Password Baru <small class="text-danger">(Opsional)</small></label>
                                    <input type="password" name="password" class="form-control" placeholder="Kosongkan jika tidak diganti">
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label>Telepon</label>
                                    <input type="text" name="phone" id="edit_phone" class="form-control" required>
                                </div>
                            </div>
                            <div class="mb-3 bg-light p-2 rounded border">
                                <label class="small fw-bold">Update Foto</label>
                                <input type="file" name="image" class="form-control form-control-sm" accept="image/*">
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
                                               function fillEditModal(id, name, email, gender, dob, spec, subId, desc, img, phone) {
                                                   document.getElementById('edit_id').value = id;
                                                   document.getElementById('edit_name').value = name;
                                                   document.getElementById('edit_email').value = email;
                                                   document.getElementById('edit_gender').value = gender;
                                                   document.getElementById('edit_dob').value = dob;
                                                   document.getElementById('edit_specialist').value = spec;
                                                   document.getElementById('edit_subsidiary').value = subId;
                                                   document.getElementById('edit_desc').value = desc;
                                                   document.getElementById('edit_old_image').value = img;
                                                   document.getElementById('edit_phone').value = phone;
                                               }
        </script>
    </body>
</html>