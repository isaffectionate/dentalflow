package Controllers;

import DAO.DoctorDAO;
import Models.Doctor;
import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet(name = "doctorServlet", urlPatterns = {"/doctorServlet"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class doctorServlet extends HttpServlet {

    // --- BAGIAN INI TIDAK DIUBAH (Fungsionalitas Search/List) ---
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String search = request.getParameter("q"); 
        String specialty = request.getParameter("specialty");
        String location = request.getParameter("location");
        
        int page = 1;
        if (request.getParameter("page") != null) {
            try { 
                page = Integer.parseInt(request.getParameter("page")); 
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        int limit = 8; 
        int offset = (page - 1) * limit;

        DoctorDAO dao = new DoctorDAO();
        ArrayList<Doctor> doctors = dao.getDoctors(search, specialty, location, offset, limit);
        int totalDoctors = dao.getTotalDoctors(search, specialty, location);
        int totalPages = (int) Math.ceil((double) totalDoctors / limit);

        request.setAttribute("doctors", doctors);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("currentPage", page);
        request.setAttribute("search", search);
        request.setAttribute("specialty", specialty);
        request.setAttribute("location", location);

        request.getRequestDispatcher("/doctor.jsp").forward(request, response);
    }

    // --- MODIFIKASI DI SINI UNTUK MENANGANI UPDATE PROFILE ---
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");

        // Jika action adalah updateProfile, jalankan logika update
        if ("updateProfile".equals(action)) {
            handleUpdateProfile(request, response);
        } else {
            // Jika bukan (misal search filter via POST), jalankan logika lama
            doGet(request, response);
        }
    }

    // Method terpisah untuk logika update agar rapi
    private void handleUpdateProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        DoctorDAO dao = new DoctorDAO();
        
        try {
            // 1. Ambil Parameter
            int id = Integer.parseInt(request.getParameter("id"));
            String fullName = request.getParameter("fullName");
            String specialist = request.getParameter("specialist");
            String phone = request.getParameter("phone");
            String gender = request.getParameter("gender");
            String description = request.getParameter("description");
            String birthDateStr = request.getParameter("birthDate");
            String password = request.getParameter("password");
            
            int subsidiaryId = 0;
            try { 
                String subIdStr = request.getParameter("subsidiaryId");
                if(subIdStr != null) subsidiaryId = Integer.parseInt(subIdStr);
            } catch (Exception e) {}

            // 2. Ambil Data Lama (untuk mempertahankan path gambar jika tidak diganti)
            Doctor doc = dao.getDoctorById(id);
            if (doc == null) {
                response.sendRedirect("Doctor/viewProfile.jsp?error=notfound");
                return;
            }

            // 3. Set Data Baru ke Object
            doc.setFullName(fullName);
            doc.setSpecialist(specialist);
            doc.setPhone(phone);
            doc.setGender(gender);
            doc.setDescription(description);
            doc.setSubsidiaryId(subsidiaryId);

            if (birthDateStr != null && !birthDateStr.isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                doc.setBirthDate(sdf.parse(birthDateStr));
            }

            // 4. Handle Upload Gambar
            Part filePart = request.getPart("image");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = System.currentTimeMillis() + "_" + getFileName(filePart);
                String uploadPath = getServletContext().getRealPath("/") + "asset" + File.separator + "images" + File.separator + "users";
                
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                
                filePart.write(uploadPath + File.separator + fileName);
                doc.setImagePath("asset/images/users/" + fileName);
            }

            // 5. Eksekusi Update ke Database
            boolean isUpdated = dao.updateProfile(doc, password);

            if (isUpdated) {
                // Update session agar perubahan langsung terlihat di pojok kiri atas
                request.getSession().setAttribute("user", doc);
                response.sendRedirect("Doctor/viewProfile.jsp?success=updated");
            } else {
                response.sendRedirect("Doctor/viewProfile.jsp?error=db");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Doctor/viewProfile.jsp?error=exception");
        }
    }

    // Helper untuk mengambil nama file upload
    private String getFileName(Part part) {
        for (String content : part.getHeader("content-disposition").split(";")) {
            if (content.trim().startsWith("filename")) {
                return content.substring(content.indexOf('=') + 1).trim().replace("\"", "");
            }
        }
        return "unknown.jpg";
    }
}