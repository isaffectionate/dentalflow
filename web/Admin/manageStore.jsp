<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.*, Models.*, java.util.ArrayList, java.text.SimpleDateFormat"%>
<%@include file="../session.jsp" %>
<%
    request.setAttribute("activeMenu", "store");
    if (!isLoggedIn || roleId != 1) { response.sendRedirect("../login.jsp");
    return; }
    
    // --- PERBAIKAN: Ambil Banner DULUAN sebelum StoreSetting ---
    // Supaya query tidak terkena efek "LIMIT 1" dari StoreSettingDAO
    String search = request.getParameter("q");
    ArrayList<TipsAndTrick> tips = new TipsAndTrickDAO().getAllTips(search);

    // Baru setelah itu ambil data Store
    StoreSettingDAO storeDao = new StoreSettingDAO();
    StoreSetting store = storeDao.getStoreInfo();
    
    // Penanganan jika data tabel kosong
    if (store == null) {
        store = new StoreSetting(0, "Nama Klinik", "asset/images/logo.png", "Deskripsi...", "@social_media", null);
    }
    
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    SimpleDateFormat sdfDisplay = new SimpleDateFormat("dd MMM yyyy");
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Pengaturan Klinik - DentalFlow</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root { --primary-teal: #3aafa9; --dark-teal: #0B666A; --light-bg: #f4f7f6; }
        body { background-color: var(--light-bg); font-family: 'Poppins', sans-serif; display: flex; }
        .main-content { flex: 1; margin-left: 260px; padding: 30px; }
        .card-custom { background: white; border-radius: 15px; border: none; box-shadow: 0 4px 20px rgba(0,0,0,0.05); }
        .section-title { color: var(--dark-teal); font-weight: 700; border-left: 5px solid var(--primary-teal); padding-left: 15px; margin-bottom: 20px; }
        .img-banner { width: 120px; height: 60px; object-fit: cover; border-radius: 8px; border: 1px solid #ddd; }
    </style>
</head>
<body>
    <jsp:include page="navigation.jsp" />
    <div class="main-content">
        <h4 class="section-title">Store Settings</h4>
        <div class="card card-custom p-4 mb-5">
            <form action="StoreSettingServlet" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="id" value="<%= store.getStoreId() %>">
                <input type="hidden" name="old_logo" value="<%= store.getLogoPath() %>">
                <div class="row">
                    <div class="col-md-3 text-center">
                        <img src="../<%= store.getLogoPath() %>" class="img-fluid rounded mb-2 shadow-sm" style="max-height: 150px;">
                        <input type="file" name="logo" class="form-control form-control-sm mt-2" accept="image/*">
                        <small class="text-muted">Logo Klinik</small>
                    </div>
                    <div class="col-md-9 px-4">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="small fw-bold">Nama Klinik</label>
                                <input type="text" name="store_name" class="form-control" value="<%= store.getStoreName() %>">
                            </div>
                            <div class="col-md-6">
                                <label class="small fw-bold">Sosial Media (Instagram/Twitter)</label>
                                <input type="text" name="social_media" class="form-control" value="<%= store.getSocialMedia() %>">
                            </div>
                            <div class="col-12">
                                <label class="small fw-bold">Deskripsi Klinik / Slogan</label>
                                <textarea name="description" class="form-control" rows="3"><%= store.getDescription() %></textarea>
                            </div>
                        </div>
                        <div class="text-end mt-4">
                            <button type="submit" class="btn btn-primary px-5 shadow" style="background: var(--dark-teal); border:none">Simpan Perubahan</button>
                        </div>
                    </div>
                </div>
            </form>
        </div>

        <div class="row align-items-center mb-4">
            <div class="col-md-3">
                <h4 class="section-title mb-0">Banner Promo</h4>
            </div>
            <div class="col-md-6">
                <form action="" method="GET">
                    <div class="input-group shadow-sm" style="border-radius: 25px; overflow: hidden;">
                        <span class="input-group-text bg-white border-end-0 ps-3"><i class="bi bi-search text-muted"></i></span>
                        <input type="text" name="q" class="form-control border-start-0 ps-0" placeholder="Cari judul tips..." value="<%= (search != null) ? search : "" %>">
                        <button class="btn btn-primary" type="submit" style="background: var(--primary-teal); border:none; padding-left:20px; padding-right:20px;">Cari</button>
                    </div>
                </form>
            </div>
            <div class="col-md-3 text-end">
                <button class="btn btn-primary rounded-pill px-4 shadow-sm" data-bs-toggle="modal" data-bs-target="#tipsModal" onclick="resetForm()" style="background: var(--primary-teal); border:none">
                    <i class="bi bi-plus-lg me-2"></i>Tambah
                </button>
            </div>
        </div>

        <div class="card card-custom">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th class="text-center" width="5%">No</th>
                            <th width="15%">Banner</th>
                            <th width="30%">Judul Tips</th>
                            <th class="text-center" width="10%">Status</th>
                            <th width="25%">Rentang Aktif</th>
                            <th class="text-center" width="15%">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% int n=1; for(TipsAndTrick t : tips) { %>
                        <tr>
                            <td class="text-center text-muted"><%= n++ %></td>
                            <td><img src="../<%= t.getImagePath() %>" class="img-banner"></td>
                            <td class="fw-bold"><%= t.getTitle() %></td>
                            <td class="text-center">
                                <span class="badge <%= t.isIsActive() ? "bg-success" : "bg-danger" %>">
                                    <%= t.isIsActive() ? "Aktif" : "Non-Aktif" %>
                                </span>
                            </td>
                            <td>
                                <small class="text-muted">
                                    <%= t.getStartDate() != null ? sdfDisplay.format(t.getStartDate()) : "Selalu" %> 
                                    - 
                                    <%= t.getEndDate() != null ? sdfDisplay.format(t.getEndDate()) : "Selalu" %>
                                </small>
                            </td>
                            <td class="text-center">
                                <div class="d-flex justify-content-center gap-1">
                                    <a href="#" class="btn btn-sm btn-outline-primary border-0" onclick="fillEditTips('<%= t.getTipsId() %>', '<%= t.getTitle() %>', '<%= t.isIsActive() %>', '<%= t.getStartDate() != null ? sdf.format(t.getStartDate()) : "" %>', '<%= t.getEndDate() != null ? sdf.format(t.getEndDate()) : "" %>', '<%= t.getImagePath() %>')">
                                        <i class="bi bi-pencil-square"></i>
                                    </a>
                                    <a href="TipsAndTrickServlet?action=delete&id=<%= t.getTipsId() %>" class="btn btn-sm btn-outline-danger border-0" onclick="return confirm('Hapus banner tips ini?')">
                                        <i class="bi bi-trash"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <jsp:include page="tipsModal.jsp" /> <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function resetForm() {
            document.getElementById('t_action').value = 'add';
            document.getElementById('t_modal_title').innerText = 'Tambah Banner';
            document.getElementById('t_title').value = '';
            document.getElementById('t_start').value = '';
            document.getElementById('t_end').value = '';
            document.getElementById('t_active').checked = true;
        }
        function fillEditTips(id, title, active, start, end, img) {
            document.getElementById('t_action').value = 'update';
            document.getElementById('t_id').value = id;
            document.getElementById('t_old_image').value = img;
            document.getElementById('t_modal_title').innerText = 'Edit Banner';
            document.getElementById('t_title').value = title;
            document.getElementById('t_active').checked = (active === 'true');
            document.getElementById('t_start').value = start;
            document.getElementById('t_end').value = end;
            new bootstrap.Modal(document.getElementById('tipsModal')).show();
        }
    </script>
</body>
</html>