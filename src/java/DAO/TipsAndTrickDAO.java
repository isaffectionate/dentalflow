package DAO;

import Config.DBConnection;
import Models.TipsAndTrick;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.*;
import java.util.ArrayList;

public class TipsAndTrickDAO extends DBConnection<TipsAndTrick> {

    public TipsAndTrickDAO() {
        this.table = "tips_and_trick";
        this.primaryKey = "tips_id";
    }

    @Override
    public TipsAndTrick toModel(ResultSet rs) {
        try {
            return new TipsAndTrick(
                    rs.getInt("tips_id"),
                    rs.getString("title"),
                    rs.getString("image_path"),
                    rs.getBoolean("is_active"),
                    rs.getTimestamp("start_date"),
                    rs.getTimestamp("end_date")
            );
        } catch (SQLException e) {
            return null;
        }
    }

    // Ganti method getAllTips yang lama dengan yang ini
    public ArrayList<TipsAndTrick> getAllTips(String search) {
        ArrayList<TipsAndTrick> list = new ArrayList<>();

        // Kita tulis query manual agar tidak tercampur dengan logic otomatis parent class
        String sql = "SELECT * FROM tips_and_trick";
        if (search != null && !search.isEmpty()) {
            sql += " WHERE title LIKE ?";
        }
        sql += " ORDER BY tips_id DESC"; // Tanpa LIMIT!

        try {
            connect(); // Membuka koneksi
            PreparedStatement ps = con.prepareStatement(sql);

            if (search != null && !search.isEmpty()) {
                ps.setString(1, "%" + search + "%");
            }

            ResultSet rs = ps.executeQuery();

            // PENTING: Pakai 'while' untuk mengambil SEMUA baris data
            while (rs.next()) {
                TipsAndTrick t = new TipsAndTrick(
                        rs.getInt("tips_id"),
                        rs.getString("title"),
                        rs.getString("image_path"),
                        rs.getBoolean("is_active"),
                        rs.getTimestamp("start_date"),
                        rs.getTimestamp("end_date")
                );
                list.add(t);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            disconnect();
        }

        return list;
    }

    public boolean insert(TipsAndTrick t) {
        String sql = "INSERT INTO tips_and_trick (title, image_path, is_active, start_date, end_date) VALUES (?, ?, ?, ?, ?)";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, t.getTitle());
            ps.setString(2, t.getImagePath());
            ps.setBoolean(3, t.isIsActive());
            ps.setTimestamp(4, t.getStartDate() != null ? new java.sql.Timestamp(t.getStartDate().getTime()) : null);
            ps.setTimestamp(5, t.getEndDate() != null ? new java.sql.Timestamp(t.getEndDate().getTime()) : null);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            return false;
        } finally {
            disconnect();
        }
    }

    public boolean update(TipsAndTrick t) {
        String sql = "UPDATE tips_and_trick SET title=?, image_path=?, is_active=?, start_date=?, end_date=? WHERE tips_id=?";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, t.getTitle());
            ps.setString(2, t.getImagePath());
            ps.setBoolean(3, t.isIsActive());
            ps.setTimestamp(4, t.getStartDate() != null ? new java.sql.Timestamp(t.getStartDate().getTime()) : null);
            ps.setTimestamp(5, t.getEndDate() != null ? new java.sql.Timestamp(t.getEndDate().getTime()) : null);
            ps.setInt(6, t.getTipsId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            return false;
        } finally {
            disconnect();
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM tips_and_trick WHERE tips_id=?";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            return false;
        } finally {
            disconnect();
        }
    }
    
    public ArrayList<TipsAndTrick> getActiveTips() {
        ArrayList<TipsAndTrick> list = new ArrayList<>();
        String sql = "SELECT * FROM tips_and_trick WHERE is_active = 1 "
                   + "AND (start_date IS NULL OR start_date <= NOW()) "
                   + "AND (end_date IS NULL OR end_date >= NOW()) "
                   + "ORDER BY tips_id DESC";
        try {
            connect();
            if (con == null) return list;
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                TipsAndTrick t = toModel(rs);
                if (t != null) list.add(t);
            }
        } catch (SQLException e) { e.printStackTrace(); } finally { disconnect(); }
        return list;
    }
}
