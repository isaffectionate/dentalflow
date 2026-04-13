package Controllers;

import DAO.UsersDAO;
import Models.Users;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "loginServlet", urlPatterns = {"/LoginServlet"}) // Sesuaikan dengan action di login.jsp
public class loginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UsersDAO dao = new UsersDAO();
        Users user = dao.authenticate(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            // Simpan atribut satu per satu agar terbaca oleh session.jsp
            session.setAttribute("isLoggedIn", true);
            session.setAttribute("user_id", user.getUserId());
            session.setAttribute("full_name", user.getFullName());
            session.setAttribute("email", user.getEmail());
            session.setAttribute("role_id", user.getRole().getRoleId());
            session.setAttribute("role_name", user.getRole().getRoleName());
            session.setAttribute("user", user); // Simpan objek utuh sebagai cadangan

            // Redirect berdasarkan role
            if (user.isAdmin()) {
                response.sendRedirect("Admin/index.jsp");
            } else if (user.isDoctor()) {
                response.sendRedirect("Doctor/index.jsp");
            } else {
                response.sendRedirect("index.jsp");
            }
        } else {
            response.sendRedirect("login.jsp?error=invalid");
        }
    }
}
