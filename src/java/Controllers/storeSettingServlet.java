package Controllers;

import DAO.StoreSettingDAO;
import Models.StoreSetting;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "StoreSettingServlet", urlPatterns = {"/Admin/StoreSettingServlet"})
@MultipartConfig(maxFileSize = 1024 * 1024 * 5)
public class storeSettingServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        int id = 0;
        if(request.getParameter("id") != null && !request.getParameter("id").isEmpty()){
            id = Integer.parseInt(request.getParameter("id"));
        }
        
        String name = request.getParameter("store_name");
        String social = request.getParameter("social_media");
        String desc = request.getParameter("description");

        String imagePath = request.getParameter("old_logo");
        Part filePart = request.getPart("logo");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uniqueName = System.currentTimeMillis() + "_" + fileName;
            String path = getServletContext().getRealPath("") + File.separator + "asset/images";
            File dir = new File(path);
            if(!dir.exists()) dir.mkdirs();
            filePart.write(path + File.separator + uniqueName);
            imagePath = "asset/images/" + uniqueName;
        }

        StoreSetting s = new StoreSetting(id, name, imagePath, desc, social, null);
        StoreSettingDAO dao = new StoreSettingDAO();
        
        boolean success = (id == 0) ? dao.insert(s) : dao.update(s);

        if (success) {
            response.sendRedirect("manageStore.jsp?status=success");
        } else {
            response.sendRedirect("manageStore.jsp?status=failed");
        }
    }
}