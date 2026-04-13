<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Reservation - DentalFlow</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

        <style>
            :root {
                --primary-teal: #3aafa9;
                --dark-teal: #1a4a4a;
                --light-bg: #f5f5f5; /* Background abu-abu muda sesuai gambar */
                --text-grey: #666;
            }

            body {
                font-family: 'Poppins', sans-serif;
                background-color: var(--light-bg);
            }

            /* Navbar Header (untuk tampilan ini, kita samakan dengan yang di 'Home') */
            .navbar-dental {
                background-color: white;
                padding: 15px 40px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.05);
                border-bottom: 1px solid #eee;
            }

            /* --- 1. RESERVATION CARD/CONTAINER --- */
            .reservation-container {
                background-color: white;
                padding: 60px 40px;
                border-radius: 10px;
                max-width: 1000px;
                margin: 40px auto;
                box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            }
            .reservation-container h1 {
                font-weight: 600;
                color: var(--dark-teal);
                margin-bottom: 40px;
                text-align: center;
                font-size: 2rem;
            }

            /* Form Styling */
            .form-label {
                font-weight: 500;
                font-size: 14px;
                color: var(--dark-teal); /* Warna teks label gelap */
                margin-bottom: 8px;
            }
            .form-control, .form-select {
                border-radius: 8px;
                padding: 12px 15px;
                font-size: 14px;
                border: 1px solid #ddd;
                font-family: 'Poppins', sans-serif !important;
            }
            .form-control:focus, .form-select:focus {
                border-color: var(--primary-teal);
                box-shadow: 0 0 0 0.2rem rgba(58, 175, 169, 0.25);
            }

            /* Input Group Calendar Icon */
            .input-group-text {
                background: white;
                border-left: none;
                color: var(--primary-teal);
                border-radius: 0 8px 8px 0;
                border-color: #ddd;
            }

            /* Button Reservasi */
            .btn-reservasi {
                background-color: var(--primary-teal);
                color: white;
                font-weight: 600;
                padding: 12px 30px;
                border-radius: 8px;
                border: none;
                float: right; /* Meletakkan tombol di kanan bawah */
                transition: background-color 0.3s;
            }
            .btn-reservasi:hover {
                background-color: var(--dark-teal);
                color: white;
            }

            /* Footer Kustom (Sesuai Desain Reservasi) */
            footer {
                background-color: var(--dark-teal);
                color: white;
                padding: 20px 0;
                font-size: 14px;
                text-align: center;
            }
            footer a {
                color: white;
                text-decoration: none;
                margin: 0 10px;
            }
            footer a:hover {
                text-decoration: underline;
            }
            footer .copyright {
                opacity: 0.7;
                margin-top: 10px;
                font-size: 12px;
            }
        </style>
    </head>
    <body>

        <jsp:include page="header.jsp" />

        <div class="reservation-container">
            <h1>Reservasi</h1>

            <form action="ReservationServlet" method="post">
                <div class="row">

                    <div class="col-md-6">

                        <div class="mb-4">
                            <label for="name" class="form-label">Nama</label>
                            <input type="text" class="form-control" id="name" name="name" required placeholder="Masukkan nama lengkap">
                        </div>

                        <div class="mb-4">
                            <label for="phone" class="form-label">Nomor Telepon</label>
                            <input type="tel" class="form-control" id="phone" name="phone" required placeholder="Contoh: 081234567890">
                        </div>

                        <div class="mb-4">
                            <label for="email" class="form-label">Email</label>
                            <input type="email" class="form-control" id="email" name="email" required placeholder="Contoh: user@email.com">
                        </div>

                        <div class="mb-4">
                            <label for="notes" class="form-label">Catatan</label>
                            <textarea class="form-control" id="notes" name="notes" rows="3" placeholder="Tambahkan catatan khusus (misal: sakit gigi, ingin konsultasi)"></textarea>
                        </div>
                    </div>

                    <div class="col-md-6">

                        <div class="row">
                            <div class="col-7 mb-4">
                                <label for="date" class="form-label">Pilih Tanggal</label>
                                <div class="input-group">
                                    <input type="date" class="form-control border-end-0" id="date" name="date" required>
                                    <span class="input-group-text"><i class="bi bi-calendar"></i></span>
                                </div>
                            </div>
                            <div class="col-5 mb-4">
                                <label for="time" class="form-label">Jam</label>
                                <select class="form-select" id="time" name="time" required>
                                    <option value="" selected disabled>Pilih</option>
                                    <option value="09:00:00">09:00 - 10:00</option>
                                    <option value="10:00:00">10:00 - 11:00</option>
                                    <option value="11:00:00">11:00 - 12:00</option>
                                    <option value="13:00:00">13:00 - 14:00 (Sesi Siang)</option>
                                    <option value="14:00:00">14:00 - 15:00</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label for="branch" class="form-label">Cabang Dental</label>
                            <select class="form-select" id="branch" name="branch" required>
                                <option value="" selected disabled>Pilih Cabang</option>
                                <option value="1">DentalFlow Bojongsoang</option>
                                <option value="2">DentalFlow Cabang GIPI</option>
                                <option value="3">DentalFlow Cabang Sawah</option>
                            </select>
                        </div>

                        <div class="mb-4">
                            <label for="service" class="form-label">Layanan</label>
                            <select class="form-select" id="service" name="service" required>
                                <option value="1">Scaling Gigi</option>
                                <option value="2">Behel Gigi</option>
                                <option value="3">Bleaching Gigi</option>
                            </select>
                        </div>

                        <div class="mb-4">
                            <label for="doctor" class="form-label">Dokter</label>
                            <select class="form-select" id="doctor" name="doctor" required>
                                <option value="1">drg. Muhammad Ahsan Said</option>
                                <option value="2">drg. Anindya Putri Wibawa</option>
                            </select>
                        </div>

                    </div>
                </div>

                <div class="clearfix">
                    <button type="submit" class="btn btn-reservasi">Reservasi</button>
                </div>

            </form>
        </div>

        <% if ("slot_full".equals(request.getParameter("error"))) { %>
        <div class="alert alert-danger mt-3">
            Maaf, jadwal dokter pada jam tersebut sudah terisi. Silakan pilih jam lain.
        </div>
        <% }%>
        <footer>
            <div class="container">
                <a href="#">Contact</a> | <a href="#">About</a> | <a href="#">Terms</a> | <a href="#">Help</a>
                <div class="copyright">
                    © 2025 DentalFlow - All rights reserved.
                </div>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            // Logika sederhana untuk memastikan Tanggal Lahir tidak bisa sebelum hari ini
            document.addEventListener('DOMContentLoaded', function () {
                const today = new Date().toISOString().split('T')[0];
                document.getElementById('date').setAttribute('min', today);
            });

            // Catatan: Logika dinamis untuk memfilter Dokter berdasarkan Cabang dan Layanan
            // harus dilakukan menggunakan AJAX/JavaScript, dan membutuhkan Servlet/API backend.
            // Untuk tampilan ini, kita hanya menyediakan struktur HTML-nya.
        </script>
    </body>
</html>