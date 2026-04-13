package Controllers;

import DAO.UsersDAO;
import Models.Users;
import Models.UserRoles;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "registerServlet", urlPatterns = {"/RegisterServlet"}) // Sesuaikan dengan action di register.jsp
public class registerServlet extends HttpServlet {

    // DentalFlow/src/java/Controllers/registerServlet.java
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // 1. Ambil data dan bersihkan (trim)
            String fullName = request.getParameter("fullName").trim();
            String email = request.getParameter("email").trim();
            String phone = request.getParameter("phone").trim();
            String gender = request.getParameter("gender");
            String dobStr = request.getParameter("dob");
            String password = request.getParameter("password");

            // 2. Validasi Server-Side yang Lebih Ketat
            String emailRegex = "^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$";
            String passRegex = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[^A-Za-z\\d]).{8,}$";

            if (fullName.isEmpty() || email.isEmpty() || phone.isEmpty() || dobStr == null || gender == null) {
                throw new Exception("Semua field wajib diisi.");
            }
            if (!email.matches(emailRegex)) {
                throw new Exception("Format email tidak valid.");
            }
            if (phone.length() < 8) {
                throw new Exception("Nomor telepon minimal 8 digit.");
            }
            if (!password.matches(passRegex)) {
                throw new Exception("Password tidak memenuhi kriteria keamanan.");
            }

            // 3. Konversi tanggal
            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
            java.util.Date dob = sdf.parse(dobStr);

            // 4. Proses DAO
            Models.Users newUser = new Models.Users();
            newUser.setFullName(fullName);
            newUser.setEmail(email);
            newUser.setGender(gender);
            newUser.setBirthDate(dob);
            newUser.setPassword(password);

            DAO.UsersDAO dao = new DAO.UsersDAO();
            boolean success = dao.registerPatient(newUser, phone);

            if (success) {
                request.setAttribute("toastType", "success");
                request.setAttribute("toastTitle", "Berhasil");
                request.setAttribute("toastMessage", "Akun berhasil dibuat! Silakan Login.");
                request.setAttribute("registrationSuccess", true);
                request.setAttribute("registeredEmail", email);
            } else {
                request.setAttribute("toastType", "error");
                request.setAttribute("toastTitle", "Registrasi Gagal");
                request.setAttribute("toastMessage", dao.getMessage());
            }

        } catch (Exception e) {
            request.setAttribute("toastType", "error");
            request.setAttribute("toastTitle", "Kesalahan");
            request.setAttribute("toastMessage", e.getMessage());
        }
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
}
