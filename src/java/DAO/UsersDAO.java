package DAO;

import Config.DBConnection;
import Models.Users;
import Models.UserRoles;
import Config.PasswordConf;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

public class UsersDAO extends DBConnection<Users> {

    public UsersDAO() {
        this.table = "users";
        this.primaryKey = "user_id";
    }

    @Override
    public Users toModel(ResultSet rs) {
        try {
            return new Users(
                    rs.getInt("user_id"),
                    rs.getString("email"),
                    rs.getString("password"),
                    rs.getString("full_name"),
                    rs.getString("gender"),
                    rs.getDate("birth_date"),
                    UserRoles.fromRoleId(rs.getInt("role_id")),
                    rs.getString("image_path"),
                    rs.getBoolean("login")
            );
        } catch (SQLException e) {
            System.out.println("Error toModel: " + e.getMessage());
            return null;
        }
    }

    public Users authenticate(String email, String password) {
        this.where("email = '" + email + "'");
        ArrayList<Users> results = this.get();
        if (!results.isEmpty()) {
            Users user = results.get(0);
            if (PasswordConf.verifyPassword(password, user.getPassword())) {
                return user;
            }
        }
        return null;
    }

    // Tambahkan method ini di dalam UsersDAO.java
    public boolean isEmailExists(String email) {
        String sql = "SELECT COUNT(*) FROM users WHERE email = ?";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            System.out.println("Error check email: " + e.getMessage());
        } finally {
            disconnect();
        }
        return false;
    }

    public boolean registerPatient(Users user, String phone) {
        if (isEmailExists(user.getEmail())) {
            this.setMessage("Email sudah terdaftar. Silakan gunakan email lain.");
            return false;
        }

        String sqlUser = "INSERT INTO users (email, password, full_name, gender, birth_date, role_id) VALUES (?, ?, ?, ?, ?, 3)";
        String sqlPatient = "INSERT INTO patient (user_id, phone) VALUES (?, ?)";

        try {
            connect();
            con.setAutoCommit(false); // Memulai Transaksi

            try (PreparedStatement psUser = con.prepareStatement(sqlUser, Statement.RETURN_GENERATED_KEYS)) {
                psUser.setString(1, user.getEmail());
                psUser.setString(2, Config.PasswordConf.hashPassword(user.getPassword()));
                psUser.setString(3, user.getFullName());
                psUser.setString(4, user.getGender());
                psUser.setDate(5, new java.sql.Date(user.getBirthDate().getTime()));
                psUser.executeUpdate();

                try (ResultSet rs = psUser.getGeneratedKeys()) {
                    if (rs.next()) {
                        int newUserId = rs.getInt(1);
                        try (PreparedStatement psPatient = con.prepareStatement(sqlPatient)) {
                            psPatient.setInt(1, newUserId);
                            psPatient.setString(2, phone);
                            psPatient.executeUpdate();

                            con.commit(); // Berhasil, simpan permanen
                            return true;
                        }
                    }
                }
            }
        } catch (SQLException e) {
            try {
                if (con != null) {
                    con.rollback();
                }
            } catch (SQLException ex) {
            }
            this.setMessage("Gagal Registrasi: " + e.getMessage());
        } finally {
            disconnect(); // Menutup koneksi
        }
        return false;
    }
}
