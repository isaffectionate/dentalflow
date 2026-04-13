<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.ServicesDAO, Models.Services, java.util.ArrayList"%>
<%@include file="../session.jsp" %>
<%    if (!isLoggedIn || roleId != 1) {
        response.sendRedirect("../login.jsp?error=unauthorized");
        return;
    }

    // 1. Logic Search
    String search = request.getParameter("q");
    if (search == null) {
        search = "";
    }

    // 2. Panggil DAO
    ArrayList<Services> list = new ServicesDAO().get(search);
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <title>Kelola Layanan - DentalFlow Admin</title>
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
            .action-btn {
                width: 32px;
                height: 32px;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                border-radius: 6px;
                transition: 0.2s;
                text-decoration: none;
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
            .img-thumbnail-custom {
                width: 60px;
                height: 40px;
                object-fit: cover;
                border-radius: 4px;
                border: 1px solid #ddd;
            }
        </style>
    </head>
    <body>

        <jsp:include page="navigation.jsp" />

        <div class="main-content">

            <div class="row align-items-center mb-4">
                <div class="col-md-4">
                    <h3 class="fw-bold" style="color: #0B666A">Kelola Layanan</h3>
                </div>
                <div class="col-md-4">
                    <form action="" method="GET">
                        <div class="input-group shadow-sm" style="border-radius: 25px; overflow: hidden;">
                            <span class="input-group-text bg-white border-end-0 ps-3">
                                <i class="bi bi-search text-muted"></i>
                            </span>
                            <input type="text" name="q" class="form-control border-start-0 ps-0" 
                                   placeholder="Cari layanan..." value="<%= search%>" style="box-shadow: none;">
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
                        <i class="bi bi-plus-lg me-2"></i> Tambah Layanan
                    </button>
                </div>
            </div>

            <%-- ALERT --%>
            <% if (request.getParameter("status") != null) {
                    String st = request.getParameter("status");
                    String msg = "Aksi berhasil.";
                    String type = "success";
                    if (st.equals("success"))
                        msg = "Layanan berhasil ditambahkan!";
                    else if (st.equals("updated"))
                        msg = "Layanan berhasil diperbarui!";
                    else if (st.equals("deleted"))
                        msg = "Layanan berhasil dihapus!";
                    else if (st.equals("failed")) {
                        msg = "Gagal menyimpan data! Cek input harga atau koneksi.";
                        type = "danger";
                    }
            %>
            <div class="alert alert-<%= type%> alert-dismissible fade show">
                <%= msg%> <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <div class="card table-card">
                <div class="table-responsive">
                    <table class="table table-hover mb-0 align-middle">
                        <thead>
                            <tr>
                                <th class="text-center" width="5%">No</th>
                                <th width="10%">Foto</th>
                                <th width="20%">Nama Layanan</th>
                                <th width="30%">Deskripsi</th>
                                <th width="20%">Estimasi Harga</th>
                                <th width="10%" class="text-center">Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int no = 1;
                                if (list != null && !list.isEmpty()) {
                                    for (Services s : list) {
                                        if (s == null)
                                            continue;
                            %>
                            <tr>
                                <td class="text-center"><%= no++%></td>
                                <td>
                                    <% if (s.getImagePath() != null && !s.getImagePath().isEmpty()) {%>
                                    <img src="../<%= s.getImagePath()%>" class="img-thumbnail-custom">
                                    <% } else { %>
                                    <span class="badge bg-light text-muted border">No IMG</span>
                                    <% }%>
                                </td>
                                <td class="fw-bold text-dark"><%= s.getName()%></td>
                                <td><small class="text-muted"><%= s.getDescription().length() > 50 ? s.getDescription().substring(0, 50) + "..." : s.getDescription()%></small></td>
                                <td class="text-primary fw-medium"><%= s.getPriceRange()%></td>
                                <td class="text-center">
                                    <div class="d-flex justify-content-center gap-1">
                                        <a href="#" class="action-btn btn-edit" 
                                           data-bs-toggle="modal" data-bs-target="#editModal"
                                           onclick="fillEditModal(
                                                           '<%= s.getServicesId()%>',
                                                           '<%= s.getName()%>',
                                                           '<%= s.getDescription() != null ? s.getDescription().replace("'", "\\'").replace("\n", " ") : ""%>',
                                                           '<%= s.formatRupiah(s.getPriceMin())%>', <%-- PANGGIL FORMATTER --%>
                                                   '<%= s.formatRupiah(s.getPriceMax())%>', <%-- PANGGIL FORMATTER --%>
                                                   '<%= (s.getImagePath() != null) ? s.getImagePath() : ""%>'
                                                           )">
                                            <i class="bi bi-pencil-fill"></i>
                                        </a>
                                        <a href="serviceServlet?action=delete&id=<%= s.getServicesId()%>" 
                                           class="action-btn btn-delete" 
                                           onclick="return confirm('Hapus layanan <%= s.getName()%>?');">
                                            <i class="bi bi-trash-fill"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <% }
                            } else { %>
                            <tr>
                                <td colspan="6" class="text-center py-5 text-muted">
                                    <i class="bi bi-search display-6 d-block mb-3 opacity-50"></i>
                                    <% if (!search.isEmpty()) {%>
                                    Tidak ditemukan layanan dengan kata kunci "<b><%= search%></b>".
                                    <% } else { %>
                                    Belum ada layanan terdaftar.
                                    <% } %>
                                </td>
                            </tr>
                            <% }%>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="modal fade" id="addModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form action="serviceServlet" method="POST" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="add">
                        <div class="modal-header">
                            <h5 class="modal-title fw-bold">Tambah Layanan</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Nama Layanan</label>
                                <input type="text" name="name" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Deskripsi</label>
                                <textarea name="description" class="form-control" rows="3" required></textarea>
                            </div>
                            <div class="row">
                                <div class="col-6 mb-3">
                                    <label class="form-label small fw-bold">Harga Min (Rp)</label>
                                    <input type="text" name="price_min" class="form-control" placeholder="500.000" required>
                                </div>
                                <div class="col-6 mb-3">
                                    <label class="form-label small fw-bold">Harga Max (Rp)</label>
                                    <input type="text" name="price_max" class="form-control" placeholder="1.000.000" required>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Foto Layanan</label>
                                <input type="file" name="image" class="form-control" accept="image/*">
                            </div>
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
            <div class="modal-dialog">
                <div class="modal-content">
                    <form action="serviceServlet" method="POST" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" id="edit_id">
                        <input type="hidden" name="old_image" id="edit_old_image">

                        <div class="modal-header">
                            <h5 class="modal-title fw-bold">Edit Layanan</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Nama Layanan</label>
                                <input type="text" name="name" id="edit_name" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Deskripsi</label>
                                <textarea name="description" id="edit_description" class="form-control" rows="3" required></textarea>
                            </div>
                            <div class="row">
                                <div class="col-6 mb-3">
                                    <label class="form-label small fw-bold">Harga Min</label>
                                    <input type="text" name="price_min" id="edit_min" class="form-control" required>
                                </div>
                                <div class="col-6 mb-3">
                                    <label class="form-label small fw-bold">Harga Max</label>
                                    <input type="text" name="price_max" id="edit_max" class="form-control" required>
                                </div>
                            </div>
                            <div class="mb-3 bg-light p-2 rounded border">
                                <label class="form-label small fw-bold">Update Foto</label>
                                <div id="preview_text" class="small text-success mb-1" style="display:none">Foto saat ini tersedia</div>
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
                                               function fillEditModal(id, name, desc, min, max, imgPath) {
                                                   document.getElementById('edit_id').value = id;
                                                   document.getElementById('edit_name').value = name;
                                                   document.getElementById('edit_description').value = desc;
                                                   document.getElementById('edit_min').value = min;
                                                   document.getElementById('edit_max').value = max;
                                                   document.getElementById('edit_old_image').value = imgPath;
                                                   if (imgPath && imgPath !== 'null' && imgPath !== '') {
                                                       document.getElementById('preview_text').style.display = 'block';
                                                   } else {
                                                       document.getElementById('preview_text').style.display = 'none';
                                                   }
                                               }

                                               // Fungsi format Rupiah saat mengetik
                                               function formatRupiahInput(e) {
                                                   let value = e.target.value.replace(/[^,\d]/g, '').toString();
                                                   let split = value.split(',');
                                                   let sisa = split[0].length % 3;
                                                   let rupiah = split[0].substr(0, sisa);
                                                   let ribuan = split[0].substr(sisa).match(/\d{3}/gi);
                                                   if (ribuan) {
                                                       let separator = sisa ? '.' : '';
                                                       rupiah += separator + ribuan.join('.');
                                                   }
                                                   e.target.value = split[1] != undefined ? rupiah + ',' + split[1] : rupiah;
                                               }

                                               // Pasang event listener ke input harga
                                               document.querySelectorAll('input[name="price_min"], input[name="price_max"]').forEach(input => {
                                                   input.addEventListener('keyup', formatRupiahInput);
                                               });
        </script>
    </body>
</html>