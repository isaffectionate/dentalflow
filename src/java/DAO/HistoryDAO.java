package DAO;

import Config.DBConnection;
import Models.History;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class HistoryDAO extends DBConnection<History> {

    public HistoryDAO() {
        this.table = "history";
    }

    // Method Insert yang sudah support 3 Gambar
    public boolean insert(History h) {
        String sql = "INSERT INTO history (patient_id, doctor_id, services_id, subsidiary_id, date, time, result, note, image_path, image_path2, image_path3, status) " +
                     "VALUES (?, ?, ?, ?, CURDATE(), CURTIME(), ?, ?, ?, ?, ?, 'Completed')";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, h.getPatientId());
            ps.setInt(2, h.getDoctorId());
            ps.setInt(3, h.getServicesId());
            ps.setInt(4, h.getSubsidiaryId());
            ps.setString(5, h.getResult());
            ps.setString(6, h.getNote());
            
            // Set Gambar 1, 2, 3 (Otomatis NULL jika tidak ada isinya)
            ps.setString(7, h.getImagePath());
            ps.setString(8, h.getImagePath2());
            ps.setString(9, h.getImagePath3());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            disconnect();
        }
    }

    @Override
    public History toModel(ResultSet rs) {
        // Implementasi toModel jika nanti diperlukan untuk view history
        return null; 
    }
}