<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.SubsidiaryDAO, Models.Subsidiary, java.util.ArrayList"%>
<%@include file="../session.jsp" %>
<%
    if (!isLoggedIn || roleId != 1) {
        response.sendRedirect("../login.jsp?error=unauthorized");
        return;
    }

    // Ambil parameter search
    String search = request.getParameter("q");
    if (search == null) search = "";

    // Panggil DAO
    SubsidiaryDAO dao = new SubsidiaryDAO();
    ArrayList<Subsidiary> list = dao.get(search);
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <title>Kelola Cabang - DentalFlow Admin</title>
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
            .action-btn { width: 32px; height: 32px; display: inline-flex; align-items: center; justify-content: center; border-radius: 6px; transition: 0.2s; text-decoration: none; }
            .btn-edit { background: #e3f2fd; color: #1976d2; }
            .btn-edit:hover { background: #1976d2; color: white; }
            .btn-delete { background: #ffebee; color: #d32f2f; }
            .btn-delete:hover { background: #d32f2f; color: white; }
            .img-thumbnail-custom { width: 60px; height: 40px; object-fit: cover; border-radius: 4px; border: 1px solid #ddd; }
        </style>
    </head>
    <body>

        <jsp:include page="navigation.jsp" />

        <div class="main-content">
            
            <div class="row align-items-center mb-4">
                <div class="col-md-4">
                    <h3 class="fw-bold" style="color: #0B666A">Kelola Cabang</h3>
                </div>

                <div class="col-md-4">
                    <form action="" method="GET">
                        <div class="input-group shadow-sm" style="border-radius: 25px; overflow: hidden;">
                            <span class="input-group-text bg-white border-end-0 ps-3">
                                <i class="bi bi-search text-muted"></i>
                            </span>
                            <input type="text" name="q" class="form-control border-start-0 ps-0" 
                                   placeholder="Cari cabang..." 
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
                        <i class="bi bi-plus-lg me-2"></i> Tambah Cabang
                    </button>
                </div>
            </div>

            <% if (request.getParameter("status") != null) {
                String msg = "";
                String type = "success";
                String st = request.getParameter("status");
                if (st.equals("success")) msg = "Data cabang berhasil ditambahkan!";
                else if (st.equals("updated")) msg = "Data cabang berhasil diperbarui!";
                else if (st.equals("deleted")) msg = "Data cabang berhasil dihapus!";
                else if (st.equals("failed")) { msg = "Gagal menyimpan data! Cek koneksi database."; type = "danger"; }
                else { msg = "Terjadi kesalahan sistem."; type = "danger"; }
            %>
            <div class="alert alert-<%= type%> alert-dismissible fade show" role="alert">
                <i class="bi bi-info-circle-fill me-2"></i> <%= msg%>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <div class="card table-card">
                <div class="table-responsive">
                    <table class="table table-hover mb-0 align-middle">
                        <thead>
                            <tr>
                                <th class="text-center" width="5%">No</th>
                                <th width="10%">Foto</th>
                                <th width="20%">Nama Cabang</th>
                                <th width="25%">Alamat</th>
                                <th width="15%">Kontak</th>
                                <th width="15%">Email</th>
                                <th width="5%" class="text-center">Map</th>
                                <th width="5%" class="text-center">Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int no = 1;
                                if (list != null && !list.isEmpty()) {
                                    for (Subsidiary s : list) {
                                        if (s == null) continue;
                            %>
                            <tr>
                                <td class="text-center"><%= no++%></td>
                                <td>
                                    <% if (s.getImagePath() != null && !s.getImagePath().isEmpty()) {%>
                                    <img src="../<%= s.getImagePath()%>" class="img-thumbnail-custom" alt="Foto">
                                    <% } else { %>
                                    <span class="badge bg-light text-muted border">No IMG</span>
                                    <% }%>
                                </td>
                                <td class="fw-bold text-dark"><%= s.getName()%></td>
                                <td><small class="text-muted"><%= s.getAddress()%></small></td>
                                <td><%= s.getContact()%></td>
                                <td><%= (s.getEmail() != null) ? s.getEmail() : "-"%></td>
                                <td class="text-center">
                                    <% if (s.getLocationURL() != null && !s.getLocationURL().isEmpty()) {%>
                                    <a href="<%= s.getLocationURL()%>" target="_blank" class="text-danger" title="Buka Maps">
                                        <i class="bi bi-geo-alt-fill fs-5"></i>
                                    </a>
                                    <% } else { %>
                                    <span class="text-muted">-</span>
                                    <% }%>
                                </td>
                                <td class="text-center">
                                    <div class="d-flex justify-content-center gap-1">
                                        <a href="#" class="action-btn btn-edit" 
                                           data-bs-toggle="modal" data-bs-target="#editModal"
                                           onclick="fillEditModal(
                                               '<%= s.getSubsidiaryId()%>',
                                               '<%= s.getName()%>',
                                               '<%= s.getAddress()%>',
                                               '<%= s.getContact()%>',
                                               '<%= (s.getEmail() != null) ? s.getEmail() : ""%>',
                                               '<%= (s.getLocationURL() != null) ? s.getLocationURL() : ""%>',
                                               '<%= (s.getImagePath() != null) ? s.getImagePath() : ""%>'
                                           )">
                                            <i class="bi bi-pencil-fill"></i>
                                        </a>

                                        <a href="subsidiaryServlet?action=delete&id=<%= s.getSubsidiaryId()%>" 
                                           class="action-btn btn-delete" 
                                           onclick="return confirm('Hapus cabang <%= s.getName()%>?');">
                                            <i class="bi bi-trash-fill"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="8" class="text-center py-5 text-muted">
                                    <i class="bi bi-search display-6 d-block mb-3 opacity-50"></i>
                                    <% if (!search.isEmpty()) { %>
                                        Tidak ditemukan cabang dengan kata kunci "<b><%= search %></b>".
                                    <% } else { %>
                                        Belum ada data cabang.
                                    <% } %>
                                </td>
                            </tr>
                            <% }%>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <jsp:include page="navigation.jsp" /> <div class="modal fade" id="addModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form action="subsidiaryServlet" method="POST" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="add">
                        <div class="modal-header">
                            <h5 class="modal-title fw-bold">Tambah Cabang Baru</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-muted">Nama Cabang</label>
                                <input type="text" name="name" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-muted">Alamat Lengkap</label>
                                <textarea name="address" class="form-control" rows="3" required></textarea>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label small fw-bold text-muted">Kontak</label>
                                    <input type="text" name="contact" class="form-control" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label small fw-bold text-muted">Email</label>
                                    <input type="email" name="email" class="form-control">
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-muted">Link Google Maps</label>
                                <input type="text" name="location_url" class="form-control">
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-muted">Foto Cabang</label>
                                <input type="file" name="image" class="form-control" accept="image/*">
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-light" data-bs-dismiss="modal">Batal</button>
                            <button type="submit" class="btn btn-primary text-white" style="background: var(--primary-teal); border:none">Simpan Data</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="modal fade" id="editModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form action="subsidiaryServlet" method="POST" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" id="edit_id">
                        <input type="hidden" name="old_image" id="edit_old_image">
                        <div class="modal-header">
                            <h5 class="modal-title fw-bold">Edit Data Cabang</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-muted">Nama Cabang</label>
                                <input type="text" name="name" id="edit_name" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-muted">Alamat Lengkap</label>
                                <textarea name="address" id="edit_address" class="form-control" rows="3" required></textarea>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label small fw-bold text-muted">Kontak</label>
                                    <input type="text" name="contact" id="edit_contact" class="form-control" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label small fw-bold text-muted">Email</label>
                                    <input type="email" name="email" id="edit_email" class="form-control">
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold text-muted">Link Google Maps</label>
                                <input type="text" name="location_url" id="edit_url" class="form-control">
                            </div>
                            <div class="mb-3 p-3 bg-light rounded border">
                                <label class="form-label small fw-bold text-muted mb-2">Foto Cabang</label>
                                <div class="d-flex align-items-center gap-3 mb-2">
                                    <div id="preview_container" style="display: none;">
                                        <span class="badge bg-success">Foto Saat Ini Tersedia</span>
                                    </div>
                                    <div id="no_preview_container">
                                        <span class="badge bg-secondary">Belum ada foto</span>
                                    </div>
                                </div>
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
            function fillEditModal(id, name, address, contact, email, url, imagePath) {
                document.getElementById('edit_id').value = id;
                document.getElementById('edit_name').value = name;
                document.getElementById('edit_address').value = address;
                document.getElementById('edit_contact').value = contact;
                document.getElementById('edit_email').value = email;
                document.getElementById('edit_url').value = url;
                document.getElementById('edit_old_image').value = imagePath;

                if (imagePath && imagePath !== 'null' && imagePath !== '') {
                    document.getElementById('preview_container').style.display = 'block';
                    document.getElementById('no_preview_container').style.display = 'none';
                } else {
                    document.getElementById('preview_container').style.display = 'none';
                    document.getElementById('no_preview_container').style.display = 'block';
                }
            }
        </script>
    </body>
</html>