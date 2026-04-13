package DAO;

import Config.DBConnection;
import Models.StoreSetting;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class StoreSettingDAO extends DBConnection<StoreSetting> {

    public StoreSettingDAO() {
        this.table = "store_setting"; // Sesuai SQL dump
        this.primaryKey = "store_id";
    }

    @Override
    public StoreSetting toModel(ResultSet rs) {
        try {
            return new StoreSetting(
                rs.getInt("store_id"),
                rs.getString("store_name"),
                rs.getString("logo_path"),
                rs.getString("description"),
                rs.getString("social_media"),
                rs.getTimestamp("updated_at")
            );
        } catch (SQLException e) { return null; }
    }

    public StoreSetting getStoreInfo() {
        this.addQuery("LIMIT 1");
        java.util.ArrayList<StoreSetting> res = this.get();
        return res.isEmpty() ? null : res.get(0);
    }

    public boolean insert(StoreSetting s) {
        String sql = "INSERT INTO store_setting (store_name, logo_path, description, social_media) VALUES (?, ?, ?, ?)";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, s.getStoreName());
            ps.setString(2, s.getLogoPath());
            ps.setString(3, s.getDescription());
            ps.setString(4, s.getSocialMedia());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { return false; } finally { disconnect(); }
    }

    public boolean update(StoreSetting s) {
        String sql = "UPDATE store_setting SET store_name=?, logo_path=?, description=?, social_media=? WHERE store_id=?";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, s.getStoreName());
            ps.setString(2, s.getLogoPath());
            ps.setString(3, s.getDescription());
            ps.setString(4, s.getSocialMedia());
            ps.setInt(5, s.getStoreId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { return false; } finally { disconnect(); }
    }
}