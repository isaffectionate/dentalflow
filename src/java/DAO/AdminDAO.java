package DAO;

import Config.DBConnection;
import Models.Admin;
import Models.UserRoles;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDAO extends DBConnection<Admin> {

    public AdminDAO() {
        this.table = "admin";
        this.primaryKey = "user_id";
    }

    @Override
    public Admin toModel(ResultSet rs) {
        try {
            return new Admin(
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
            return null;
        }
    }
}