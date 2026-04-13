package Controllers;

import DAO.TipsAndTrickDAO;
import Models.TipsAndTrick;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "TipsAndTrickServlet", urlPatterns = {"/Admin/TipsAndTrickServlet"})
@MultipartConfig(maxFileSize = 1024 * 1024 * 5)
public class tipsAndTrickServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            new TipsAndTrickDAO().delete(id);
            response.sendRedirect("manageStore.jsp?status=deleted");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        TipsAndTrickDAO dao = new TipsAndTrickDAO();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

        try {
            String title = request.getParameter("title");
            boolean active = request.getParameter("is_active") != null;
            java.util.Date start = request.getParameter("start_date").isEmpty() ? null : sdf.parse(request.getParameter("start_date"));
            java.util.Date end = request.getParameter("end_date").isEmpty() ? null : sdf.parse(request.getParameter("end_date"));

            String imagePath = request.getParameter("old_image");
            Part filePart = request.getPart("image");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String uniqueName = System.currentTimeMillis() + "_" + fileName;
                String path = getServletContext().getRealPath("") + File.separator + "asset/images/banner";
                filePart.write(path + File.separator + uniqueName);
                imagePath = "asset/images/banner/" + uniqueName;
            }

            if ("add".equals(action)) {
                TipsAndTrick t = new TipsAndTrick(0, title, imagePath, active, start, end);
                dao.insert(t);
            } else if ("update".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                TipsAndTrick t = new TipsAndTrick(id, title, imagePath, active, start, end);
                dao.update(t);
            }
            response.sendRedirect("manageStore.jsp?status=success");
        } catch (Exception e) { response.sendRedirect("manageStore.jsp?status=error"); }
    }
}