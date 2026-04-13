package DAO;

import Config.DBConnection;
import Models.Subsidiary;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class SubsidiaryDAO extends DBConnection<Subsidiary> {

    public SubsidiaryDAO() {
        this.table = "subsidiary";
        this.primaryKey = "subsidiary_id";
    }

    @Override
    public Subsidiary toModel(ResultSet rs) {
        try {
            return new Subsidiary(
                    rs.getInt("subsidiary_id"),
                    rs.getString("name"),
                    rs.getString("address"),
                    rs.getString("contact"),
                    rs.getString("email"),
                    rs.getString("location_url"),
                    rs.getString("image_path")
            );
        } catch (SQLException e) {
            return null;
        }
    }

    // --- PERBAIKAN METHOD GET ---
    public ArrayList<Subsidiary> get(String search) {
        ArrayList<Subsidiary> list = new ArrayList<>();
        // Query mencari berdasarkan Nama ATAU Alamat
        String sql = "SELECT * FROM subsidiary WHERE name LIKE ? OR address LIKE ? ORDER BY name ASC";

        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);

            // Logic: Jika search null, anggap string kosong "" (artinya tampilkan semua karena %% mencakup semua)
            String keyword = (search != null) ? search : "";
            String searchPattern = "%" + keyword + "%";

            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(toModel(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            disconnect();
        }
        return list;
    }

    // --- PERBAIKAN METHOD INSERT ---
    public boolean insert(Subsidiary s) {
        // Pastikan kolom DB sesuai dengan yang NOT NULL di database Anda
        String sql = "INSERT INTO subsidiary (name, address, contact, email, location_url, image_path) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            connect();
            if (con == null) {
                return false; // Cek koneksi
            }
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, s.getName());
            ps.setString(2, s.getAddress());
            ps.setString(3, s.getContact());
            ps.setString(4, s.getEmail());
            ps.setString(5, s.getLocationURL());
            ps.setString(6, s.getImagePath());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error Insert Subsidiary: " + e.getMessage());
            return false;
        } finally {
            disconnect();
        }
    }

    // --- PERBAIKAN METHOD UPDATE ---
    public boolean update(Subsidiary s) {
        String sql = "UPDATE subsidiary SET name=?, address=?, contact=?, email=?, location_url=?, image_path=? WHERE subsidiary_id=?";
        try {
            connect();
            if (con == null) {
                return false; // Cek koneksi
            }
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, s.getName());
            ps.setString(2, s.getAddress());
            ps.setString(3, s.getContact());
            ps.setString(4, s.getEmail());
            ps.setString(5, s.getLocationURL());
            ps.setString(6, s.getImagePath());
            ps.setInt(7, s.getSubsidiaryId());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error Update Subsidiary: " + e.getMessage());
            return false;
        } finally {
            disconnect();
        }
    }

    // Method delete & count biarkan seperti sebelumnya, tapi pastikan ada cek con == null juga jika perlu.
    public boolean delete(int id) {
        String sql = "DELETE FROM subsidiary WHERE subsidiary_id=?";
        try {
            connect();
            if (con == null) {
                return false;
            }
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            return false;
        } finally {
            disconnect();
        }
    }
    
    public int getTotalSubsidiaries() {
        int count = 0;
        try {
            this.connect();
            if (con == null || stmt == null) {
                return 0;
            }

            String query = "SELECT COUNT(*) FROM subsidiary";
            ResultSet rs = stmt.executeQuery(query);
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println("Error Count Subsidiary: " + e.getMessage());
        } finally {
            this.disconnect();
        }
        return count;
    }
}
