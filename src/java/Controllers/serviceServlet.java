package Controllers;

import DAO.ServicesDAO;
import Models.Services;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet(name = "serviceServlet", urlPatterns = {"/Admin/serviceServlet"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class serviceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            // Cek hasil delete
            if (new ServicesDAO().delete(id)) {
                response.sendRedirect("manageServices.jsp?status=deleted");
            } else {
                response.sendRedirect("manageServices.jsp?status=failed");
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        ServicesDAO dao = new ServicesDAO();
        
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        
        // --- PERBAIKAN UTAMA: Sanitasi Input Harga ---
        // Hapus karakter titik (.) atau koma (,) agar menjadi angka murni
        // Contoh: "500.000" menjadi "500000"
        String priceMinStr = request.getParameter("price_min");
        String priceMaxStr = request.getParameter("price_max");
        
        if (priceMinStr != null) priceMinStr = priceMinStr.replaceAll("[^0-9]", ""); // Hanya ambil angka
        if (priceMaxStr != null) priceMaxStr = priceMaxStr.replaceAll("[^0-9]", "");
        
        // --- UPLOAD IMAGE LOGIC ---
        String imagePath = null;
        Part filePart = request.getPart("image");
        
        if (filePart != null && filePart.getSize() > 0 && filePart.getSubmittedFileName() != null && !filePart.getSubmittedFileName().isEmpty()) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uniqueFileName = System.currentTimeMillis() + "_" + fileName;
            
            String uploadDir = request.getServletContext().getRealPath("") + File.separator + "asset" + File.separator + "images" + File.separator + "services";
            File uploadDirFile = new File(uploadDir);
            if (!uploadDirFile.exists()) uploadDirFile.mkdirs();
            
            filePart.write(uploadDir + File.separator + uniqueFileName);
            imagePath = "asset/images/services/" + uniqueFileName;
        } else {
            imagePath = request.getParameter("old_image");
        }

        if ("add".equals(action)) {
            // Gunakan variabel price yang sudah dibersihkan (priceMinStr)
            Services s = new Services(0, name, description, priceMinStr, priceMaxStr, imagePath);
            
            if (dao.insert(s)) {
                response.sendRedirect("manageServices.jsp?status=success");
            } else {
                response.sendRedirect("manageServices.jsp?status=failed");
            }
            
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Services s = new Services(id, name, description, priceMinStr, priceMaxStr, imagePath);
            
            if (dao.update(s)) {
                response.sendRedirect("manageServices.jsp?status=updated");
            } else {
                response.sendRedirect("manageServices.jsp?status=failed");
            }
        }
    }
}