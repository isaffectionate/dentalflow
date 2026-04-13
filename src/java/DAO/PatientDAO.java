package DAO;

import Config.DBConnection;
import Config.PasswordConf;
import Models.Patient;
import Models.UserRoles;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

public class PatientDAO extends DBConnection<Patient> {
    
    public PatientDAO() {
        this.table = "patient";
    }

    @Override
    public Patient toModel(ResultSet rs) {
        try {
            return new Patient(
                rs.getInt("user_id"),
                rs.getString("email"),
                rs.getString("password"),
                rs.getString("full_name"),
                rs.getString("gender"),
                rs.getDate("birth_date"),
                UserRoles.fromRoleId(rs.getInt("role_id")),
                rs.getString("image_path"),
                false, 
                rs.getString("phone")
            );
        } catch (SQLException e) { return null; }
    }

    // --- PERBAIKAN: Method GET dengan Fitur Search & Cek Koneksi ---
    public ArrayList<Patient> getPatients(String search) {
        ArrayList<Patient> list = new ArrayList<>();
        
        // Query mencari berdasarkan Nama, Email, atau No. Telepon
        String query = "SELECT users.*, patient.phone FROM patient " +
                       "JOIN users ON patient.user_id = users.user_id " +
                       "WHERE users.full_name LIKE ? OR users.email LIKE ? OR patient.phone LIKE ? " +
                       "ORDER BY users.full_name ASC";
        try {
            connect();
            // CEK KONEKSI (Mencegah Error 500)
            if (con == null) {
                System.out.println("ERROR: Koneksi Database Gagal di PatientDAO.getPatients()");
                return list; 
            }
            
            PreparedStatement ps = con.prepareStatement(query);
            
            // Jika search null, anggap kosong (tampilkan semua)
            String keyword = (search != null) ? search : "";
            String pattern = "%" + keyword + "%";
            
            ps.setString(1, pattern); // Cek Nama
            ps.setString(2, pattern); // Cek Email
            ps.setString(3, pattern); // Cek No HP
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(toModel(rs));
            }
        } catch (SQLException e) {
            System.out.println("Error Get Patients: " + e.getMessage());
        } finally { disconnect(); }
        return list;
    }
    
    // Method lama getAllPatients bisa dihapus atau redirect ke getPatients(null)
    public ArrayList<Patient> getAllPatients() {
        return getPatients("");
    }

    // HITUNG TOTAL
    public int getTotalPatients() {
        int count = 0;
        try {
            connect();
            if (con == null) return 0;
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM patient");
            if (rs.next()) count = rs.getInt(1);
        } catch (SQLException e) { 
        } finally { disconnect(); }
        return count;
    }

    // INSERT (TRANSACTION: Users + Patient)
    public boolean insert(Patient p) {
        String sqlUser = "INSERT INTO users (email, password, full_name, gender, birth_date, role_id, image_path) VALUES (?, ?, ?, ?, ?, 3, ?)";
        String sqlPatient = "INSERT INTO patient (user_id, phone) VALUES (?, ?)";

        try {
            connect();
            // Cek Koneksi
            if (con == null) return false;
            
            con.setAutoCommit(false); // Mulai Transaksi

            // 1. Insert ke tabel USERS
            PreparedStatement psUser = con.prepareStatement(sqlUser, Statement.RETURN_GENERATED_KEYS);
            psUser.setString(1, p.getEmail());
            psUser.setString(2, PasswordConf.hashPassword(p.getPassword())); 
            psUser.setString(3, p.getFullName());
            psUser.setString(4, p.getGender());
            psUser.setDate(5, new java.sql.Date(p.getBirthDate().getTime()));
            psUser.setString(6, p.getImagePath());
            
            int affected = psUser.executeUpdate();
            if (affected == 0) throw new SQLException("Gagal insert user");

            // 2. Ambil ID User yang baru dibuat
            int newUserId = 0;
            try (ResultSet generatedKeys = psUser.getGeneratedKeys()) {
                if (generatedKeys.next()) newUserId = generatedKeys.getInt(1);
            }

            // 3. Insert ke tabel PATIENT
            PreparedStatement psPatient = con.prepareStatement(sqlPatient);
            psPatient.setInt(1, newUserId);
            psPatient.setString(2, p.getPhone());
            psPatient.executeUpdate();

            con.commit(); // Simpan Permanen
            return true;

        } catch (SQLException e) {
            try { if (con != null) con.rollback(); } catch (SQLException ex) {} 
            System.out.println("Error Insert Patient: " + e.getMessage());
            return false;
        } finally { disconnect(); }
    }

    // UPDATE (TRANSACTION)
    public boolean update(Patient p) {
        String sqlUser = "UPDATE users SET full_name=?, gender=?, birth_date=?, image_path=? WHERE user_id=?";
        String sqlPatient = "UPDATE patient SET phone=? WHERE user_id=?";

        try {
            connect();
            if (con == null) return false;
            
            con.setAutoCommit(false);

            PreparedStatement psUser = con.prepareStatement(sqlUser);
            psUser.setString(1, p.getFullName());
            psUser.setString(2, p.getGender());
            psUser.setDate(3, new java.sql.Date(p.getBirthDate().getTime()));
            psUser.setString(4, p.getImagePath());
            psUser.setInt(5, p.getUserId());
            psUser.executeUpdate();

            PreparedStatement psPatient = con.prepareStatement(sqlPatient);
            psPatient.setString(1, p.getPhone());
            psPatient.setInt(2, p.getUserId());
            psPatient.executeUpdate();

            con.commit();
            return true;
        } catch (SQLException e) {
            try { if (con != null) con.rollback(); } catch (SQLException ex) {}
            return false;
        } finally { disconnect(); }
    }

    // DELETE
    public boolean delete(int userId) {
        String sql = "DELETE FROM users WHERE user_id=?"; 
        try {
            connect();
            if (con == null) return false;
            
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { return false; } finally { disconnect(); }
    }
}