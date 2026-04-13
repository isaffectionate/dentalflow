package Controllers;

import DAO.SubsidiaryDAO;
import Models.Subsidiary;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig; // WAJIB ADA
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet(name = "subsidiaryServlet", urlPatterns = {"/Admin/subsidiaryServlet"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class subsidiaryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Logika Hapus (Sama seperti sebelumnya)
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            new SubsidiaryDAO().delete(id);
            response.sendRedirect("manageSubsidiary.jsp?status=deleted");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        SubsidiaryDAO dao = new SubsidiaryDAO();
        
        // Ambil parameter & Handle Upload Image (Kode sama seperti sebelumnya) ...
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String contact = request.getParameter("contact");
        String email = request.getParameter("email");
        String maps = request.getParameter("location_url");
        
        // Logic Upload Image (SINGKATKAN SCRIPT INI SESUAI YG LAMA)
        String imagePath = null;
        Part filePart = request.getPart("image");
        if (filePart != null && filePart.getSize() > 0 && filePart.getSubmittedFileName() != null) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uniqueFileName = System.currentTimeMillis() + "_" + fileName;
            String uploadDir = request.getServletContext().getRealPath("") + File.separator + "asset" + File.separator + "images" + File.separator + "subsidiaries";
            File uploadDirFile = new File(uploadDir);
            if (!uploadDirFile.exists()) uploadDirFile.mkdirs();
            filePart.write(uploadDir + File.separator + uniqueFileName);
            imagePath = "asset/images/subsidiaries/" + uniqueFileName;
        } else {
            imagePath = request.getParameter("old_image");
        }

        // --- PERBAIKAN LOGIC EKSEKUSI ---
        if ("add".equals(action)) {
            Subsidiary s = new Subsidiary(0, name, address, contact, email, maps, imagePath);
            
            // CEK HASIL INSERT
            if (dao.insert(s)) {
                response.sendRedirect("manageSubsidiary.jsp?status=success");
            } else {
                // Jika gagal (misal koneksi error), kirim status failed
                response.sendRedirect("manageSubsidiary.jsp?status=failed");
            }
            
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Subsidiary s = new Subsidiary(id, name, address, contact, email, maps, imagePath);
            
            // CEK HASIL UPDATE
            if (dao.update(s)) {
                response.sendRedirect("manageSubsidiary.jsp?status=updated");
            } else {
                response.sendRedirect("manageSubsidiary.jsp?status=failed");
            }
        }
    }
}