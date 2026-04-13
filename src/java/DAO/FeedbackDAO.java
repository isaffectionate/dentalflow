package DAO;

import Config.DBConnection;
import Models.Feedback;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class FeedbackDAO extends DBConnection<Feedback> {

    public FeedbackDAO() {
        this.table = "feedback";
    }

    @Override
    public Feedback toModel(ResultSet rs) {
        try {
            Feedback f = new Feedback();
            f.setFeedbackId(rs.getInt("feedback_id"));
            f.setUserId(rs.getInt("user_id"));
            f.setDoctorId(rs.getInt("doctor_id"));
            f.setSubsidiaryId(rs.getInt("subsidiary_id"));
            f.setComment(rs.getString("comment")); // Sesuai kolom DB
            f.setCreatedAt(rs.getTimestamp("created_at"));
            
            // Mapping field JOIN jika tersedia
            try {
                f.setPatientName(rs.getString("patient_name"));
                f.setDoctorName(rs.getString("doctor_name"));
            } catch (SQLException e) {}
            
            return f;
        } catch (SQLException e) { return null; }
    }

    public Feedback getFeedbackByReservation(int patientId, int doctorId) {
        Feedback f = null;
        String sql = "SELECT f.*, u_pat.full_name AS patient_name, u_doc.full_name AS doctor_name " +
                     "FROM feedback f " +
                     "JOIN users u_pat ON f.user_id = u_pat.user_id " +
                     "JOIN users u_doc ON f.doctor_id = u_doc.user_id " +
                     "WHERE f.user_id = ? AND f.doctor_id = ? " +
                     "ORDER BY f.created_at DESC LIMIT 1";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, patientId);
            ps.setInt(2, doctorId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                f = toModel(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); } finally { disconnect(); }
        return f;
    }

    public ArrayList<Feedback> getAllFeedback(String search) {
        ArrayList<Feedback> list = new ArrayList<>();
        String query = "SELECT f.*, u_pat.full_name AS patient_name, u_doc.full_name AS doctor_name " +
                       "FROM feedback f " +
                       "JOIN users u_pat ON f.user_id = u_pat.user_id " +
                       "JOIN users u_doc ON f.doctor_id = u_doc.user_id " +
                       "WHERE u_pat.full_name LIKE ? OR f.comment LIKE ? " +
                       "ORDER BY f.created_at DESC";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(query);
            String pattern = "%" + (search != null ? search : "") + "%";
            ps.setString(1, pattern);
            ps.setString(2, pattern);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(toModel(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); } finally { disconnect(); }
        return list;
    }
}