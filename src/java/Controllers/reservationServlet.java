package Controllers;

import DAO.ReservationDAO;
import Models.Reservation;
import java.io.IOException;
import java.text.SimpleDateFormat;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "reservationServlet", urlPatterns = {"/Admin/reservationServlet", "/reservationServlet"})
public class reservationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            new ReservationDAO().delete(id);
            response.sendRedirect("manageReservation.jsp?status=deleted");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        ReservationDAO dao = new ReservationDAO();

        try {
            String dateStr = request.getParameter("date");
            String timeStr = request.getParameter("time");
            int doctorId = Integer.parseInt(request.getParameter("doctor"));
            int subsidiaryId = Integer.parseInt(request.getParameter("branch"));
            int serviceId = Integer.parseInt(request.getParameter("service"));
            String note = request.getParameter("notes");
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            java.util.Date resDate = sdf.parse(dateStr);

            if ("add".equals(action)) {
                int patientId = Integer.parseInt(request.getParameter("patient"));
                String phone = request.getParameter("phone");
                String email = request.getParameter("email");
                
                Reservation r = new Reservation(0, patientId, doctorId, subsidiaryId, serviceId, phone, email, resDate, timeStr, note);
                r.setStatus("Pending"); 
                dao.createReservation(r);
                response.sendRedirect("manageReservation.jsp?status=success");

            } else if ("update".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String status = request.getParameter("status");
                
                Reservation r = new Reservation();
                r.setReservationId(id);
                r.setDoctorId(doctorId);
                r.setSubsidiaryId(subsidiaryId);
                r.setServicesId(serviceId);
                r.setReservationDate(resDate);
                r.setReservationTime(timeStr);
                r.setStatus(status);
                r.setNote(note);

                dao.update(r);
                response.sendRedirect("manageReservation.jsp?status=updated");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manageReservation.jsp?status=error");
        }
    }
}