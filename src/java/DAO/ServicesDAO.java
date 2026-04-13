package DAO;

import Config.DBConnection;
import Models.Services;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class ServicesDAO extends DBConnection<Services> {
    public ServicesDAO() {
        this.table = "services";
        this.primaryKey = "services_id";
    }

    @Override
    public Services toModel(ResultSet rs) {
        try {
            return new Services(
                rs.getInt("services_id"),
                rs.getString("name"),
                rs.getString("description"),
                rs.getString("price_min"),
                rs.getString("price_max"),
                rs.getString("image_path")
            );
        } catch (SQLException e) { return null; }
    }
    
    // --- METHOD GET (SEARCH) & CEK KONEKSI ---
    public ArrayList<Services> get(String search) {
        ArrayList<Services> list = new ArrayList<>();
        String sql = "SELECT * FROM services WHERE name LIKE ? OR description LIKE ? ORDER BY name ASC";
        try {
            connect();
            if (con == null) return list; // Cek Koneksi agar tidak Error 500
            
            PreparedStatement ps = con.prepareStatement(sql);
            String keyword = (search != null) ? search : "";
            String pattern = "%" + keyword + "%";
            
            ps.setString(1, pattern);
            ps.setString(2, pattern);
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(toModel(rs));
            }
        } catch (SQLException e) {
            System.out.println("Error Get Services: " + e.getMessage());
        } finally { disconnect(); }
        return list;
    }

    public int getTotalServices() {
        int count = 0;
        try {
            connect();
            if (con == null) return 0;
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM services");
            if (rs.next()) count = rs.getInt(1);
        } catch (SQLException e) { 
        } finally { disconnect(); }
        return count;
    }

    // --- INSERT (CEK KONEKSI) ---
    public boolean insert(Services s) {
        String sql = "INSERT INTO services (name, description, price_min, price_max, image_path) VALUES (?, ?, ?, ?, ?)";
        try {
            connect();
            if (con == null) return false; // Cek koneksi
            
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, s.getName());
            ps.setString(2, s.getDescription());
            ps.setString(3, s.getPriceMin());
            ps.setString(4, s.getPriceMax());
            ps.setString(5, s.getImagePath());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error Insert Service: " + e.getMessage());
            return false;
        } finally { disconnect(); }
    }

    // --- UPDATE (CEK KONEKSI) ---
    public boolean update(Services s) {
        String sql = "UPDATE services SET name=?, description=?, price_min=?, price_max=?, image_path=? WHERE services_id=?";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, s.getName());
            ps.setString(2, s.getDescription());
            ps.setString(3, s.getPriceMin());
            ps.setString(4, s.getPriceMax());
            ps.setString(5, s.getImagePath());
            ps.setInt(6, s.getServicesId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error Update Service: " + e.getMessage());
            return false;
        } finally { disconnect(); }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM services WHERE services_id=?";
        try {
            connect();
            if (con == null) return false;
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { return false; } finally { disconnect(); }
    }
}