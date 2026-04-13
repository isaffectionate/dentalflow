package Controllers;

import DAO.PatientDAO;
import Models.Patient;
import Models.UserRoles;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet(name = "patientServlet", urlPatterns = {"/Admin/patientServlet"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class patientServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            new PatientDAO().delete(id);
            response.sendRedirect("managePatient.jsp?status=deleted");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        PatientDAO dao = new PatientDAO();
        
        // Ambil Parameter Form
        String fullName = request.getParameter("full_name");
        String email = request.getParameter("email");
        String password = request.getParameter("password"); // Bisa kosong saat Edit
        String phone = request.getParameter("phone");
        String gender = request.getParameter("gender");
        String dobStr = request.getParameter("birth_date");
        
        // Parse Tanggal Lahir
        Date birthDate = new Date();
        try { birthDate = new SimpleDateFormat("yyyy-MM-dd").parse(dobStr); } catch (Exception e) {}

        // Upload Foto Profil
        String imagePath = null;
        Part filePart = request.getPart("image");
        if (filePart != null && filePart.getSize() > 0 && filePart.getSubmittedFileName() != null) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uniqueFileName = System.currentTimeMillis() + "_" + fileName;
            String uploadDir = request.getServletContext().getRealPath("") + File.separator + "asset" + File.separator + "images" + File.separator + "users";
            
            File uploadDirFile = new File(uploadDir);
            if (!uploadDirFile.exists()) uploadDirFile.mkdirs();
            
            filePart.write(uploadDir + File.separator + uniqueFileName);
            imagePath = "asset/images/users/" + uniqueFileName;
        } else {
            imagePath = request.getParameter("old_image");
        }

        if ("add".equals(action)) {
            // Role ID 3 = Patient
            Patient p = new Patient(0, email, password, fullName, gender, birthDate, UserRoles.PATIENT, imagePath, false, phone);
            dao.insert(p);
            response.sendRedirect("managePatient.jsp?status=success");
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            // Password tidak diupdate di sini untuk keamanan, biarkan string kosong atau ambil logic lain jika perlu
            Patient p = new Patient(id, email, "", fullName, gender, birthDate, UserRoles.PATIENT, imagePath, false, phone);
            dao.update(p);
            response.sendRedirect("managePatient.jsp?status=updated");
        }
    }
}