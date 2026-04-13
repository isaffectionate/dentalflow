package DAO;

import Config.DBConnection;
import Config.PasswordConf;
import Models.Doctor;
import Models.UserRoles;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

public class DoctorDAO extends DBConnection<Doctor> {

    public DoctorDAO() {
        this.table = "doctor";
    }

    @Override
    public Doctor toModel(ResultSet rs) {
        try {
            return new Doctor(
                    rs.getInt("user_id"),
                    rs.getString("email"),
                    rs.getString("password"),
                    rs.getString("full_name"),
                    rs.getString("gender"),
                    rs.getDate("birth_date"),
                    UserRoles.fromRoleId(rs.getInt("role_id")),
                    rs.getString("image_path"),
                    false,
                    rs.getString("spesialist"), // Pastikan nama kolom DB sesuai (spesialist/specialist)
                    rs.getInt("subsidiary_id"),
                    rs.getString("description"),
                    rs.getString("phone")
            );
        } catch (SQLException e) {
            return null;
        }
    }

    // ==========================================
    // 1. FITUR ADMIN (Mirip PatientDAO.getAllPatients)
    // ==========================================
    public ArrayList<Doctor> getAllDoctors(String search) {
        ArrayList<Doctor> list = new ArrayList<>();
        // Query dengan filter pencarian
        String query = "SELECT users.*, doctor.spesialist, doctor.subsidiary_id, doctor.description, doctor.phone "
                + "FROM doctor JOIN users ON doctor.user_id = users.user_id "
                + "WHERE users.full_name LIKE ? OR users.email LIKE ? OR doctor.spesialist LIKE ? "
                + "ORDER BY users.full_name ASC";

        try {
            connect();
            if (con == null) {
                return list;
            }
            PreparedStatement ps = con.prepareStatement(query);

            String pattern = "%" + (search != null ? search : "") + "%";
            ps.setString(1, pattern);
            ps.setString(2, pattern);
            ps.setString(3, pattern);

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

    // INSERT (TRANSACTION: USERS + DOCTOR) - MENGIKUTI POLA PATIENT DAO
    public boolean insert(Doctor d) {
        String sqlUser = "INSERT INTO users (email, password, full_name, gender, birth_date, role_id, image_path) VALUES (?, ?, ?, ?, ?, 2, ?)";
        String sqlDoc = "INSERT INTO doctor (user_id, spesialist, subsidiary_id, description, phone) VALUES (?, ?, ?, ?, ?)";

        try {
            connect();
            con.setAutoCommit(false); // Mulai Transaksi

            // A. Insert ke tabel USERS
            PreparedStatement psUser = con.prepareStatement(sqlUser, Statement.RETURN_GENERATED_KEYS);
            psUser.setString(1, d.getEmail());
            psUser.setString(2, PasswordConf.hashPassword(d.getPassword()));
            psUser.setString(3, d.getFullName());
            psUser.setString(4, d.getGender());
            // Cek Null pada tanggal
            if (d.getBirthDate() != null) {
                psUser.setDate(5, new java.sql.Date(d.getBirthDate().getTime()));
            } else {
                psUser.setDate(5, null);
            }

            psUser.setString(6, d.getImagePath());

            int affected = psUser.executeUpdate();
            if (affected == 0) {
                throw new SQLException("Gagal insert user.");
            }

            // B. Ambil ID User baru
            int newUserId = 0;
            try (ResultSet generatedKeys = psUser.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    newUserId = generatedKeys.getInt(1);
                }
            }

            // C. Insert ke tabel DOCTOR
            PreparedStatement psDoc = con.prepareStatement(sqlDoc);
            psDoc.setInt(1, newUserId);
            psDoc.setString(2, d.getSpecialist());
            psDoc.setInt(3, d.getSubsidiaryId());
            psDoc.setString(4, d.getDescription());
            psDoc.setString(5, d.getPhone());
            psDoc.executeUpdate();

            con.commit(); // Simpan Permanen
            return true;
        } catch (SQLException e) {
            try {
                if (con != null) {
                    con.rollback();
                }
            } catch (SQLException ex) {
            }
            System.out.println("ERROR INSERT DOCTOR: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            disconnect();
        }
    }

    // UPDATE (TRANSACTION)
    public boolean update(Doctor d) {
        // Cek apakah user mengisi password baru?
        boolean isPasswordChange = (d.getPassword() != null && !d.getPassword().trim().isEmpty());

        // Siapkan query dinamis
        String sqlUser;
        if (isPasswordChange) {
            // Jika ganti password, sertakan kolom password
            sqlUser = "UPDATE users SET full_name=?, gender=?, birth_date=?, image_path=?, password=? WHERE user_id=?";
        } else {
            // Jika tidak, skip kolom password
            sqlUser = "UPDATE users SET full_name=?, gender=?, birth_date=?, image_path=? WHERE user_id=?";
        }

        String sqlDoc = "UPDATE doctor SET spesialist=?, subsidiary_id=?, description=?, phone=? WHERE user_id=?";

        try {
            connect();
            con.setAutoCommit(false);

            // --- UPDATE TABEL USERS ---
            PreparedStatement psUser = con.prepareStatement(sqlUser);
            psUser.setString(1, d.getFullName());
            psUser.setString(2, d.getGender());
            psUser.setDate(3, d.getBirthDate() != null ? new java.sql.Date(d.getBirthDate().getTime()) : null);
            psUser.setString(4, d.getImagePath());

            if (isPasswordChange) {
                // Index 5 adalah Password (Dihash dulu)
                psUser.setString(5, PasswordConf.hashPassword(d.getPassword()));
                // Index 6 adalah ID
                psUser.setInt(6, d.getUserId());
            } else {
                // Index 5 adalah ID
                psUser.setInt(5, d.getUserId());
            }
            psUser.executeUpdate();

            // --- UPDATE TABEL DOCTOR ---
            PreparedStatement psDoc = con.prepareStatement(sqlDoc);
            psDoc.setString(1, d.getSpecialist());
            psDoc.setInt(2, d.getSubsidiaryId());
            psDoc.setString(3, d.getDescription());
            psDoc.setString(4, d.getPhone());
            psDoc.setInt(5, d.getUserId());
            psDoc.executeUpdate();

            con.commit();
            return true;
        } catch (SQLException e) {
            try {
                if (con != null) {
                    con.rollback();
                }
            } catch (SQLException ex) {
            }
            System.out.println("ERROR UPDATE: " + e.getMessage());
            return false;
        } finally {
            disconnect();
        }
    }

    // DELETE
    public boolean delete(int id) {
        String sql = "DELETE FROM users WHERE user_id=?";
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

    // ==========================================
    // 2. FITUR PUBLIK (Untuk doctorServlet)
    // ==========================================
    // Saya mengganti logic 'this.select/join' (yg error) dengan PreparedStatement standar
    public ArrayList<Doctor> getDoctors(String search, String specialty, String location, int offset, int limit) {
        ArrayList<Doctor> list = new ArrayList<>();
        StringBuilder query = new StringBuilder("SELECT users.*, doctor.* FROM doctor JOIN users ON doctor.user_id = users.user_id WHERE 1=1");
        ArrayList<Object> params = new ArrayList<>();

        if (search != null && !search.trim().isEmpty()) {
            query.append(" AND users.full_name LIKE ?");
            params.add("%" + search + "%");
        }
        if (specialty != null && !specialty.trim().isEmpty()) {
            query.append(" AND doctor.spesialist = ?");
            params.add(specialty);
        }
        if (location != null && !location.trim().isEmpty() && !location.equals("0")) {
            query.append(" AND doctor.subsidiary_id = ?");
            params.add(Integer.parseInt(location));
        }

        query.append(" LIMIT ? OFFSET ?");
        params.add(limit);
        params.add(offset);

        try {
            connect();
            PreparedStatement ps = con.prepareStatement(query.toString());
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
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

    public int getTotalDoctors(String search, String specialty, String location) {
        int count = 0;
        StringBuilder query = new StringBuilder("SELECT COUNT(*) FROM doctor JOIN users ON doctor.user_id = users.user_id WHERE 1=1");
        ArrayList<Object> params = new ArrayList<>();

        if (search != null && !search.trim().isEmpty()) {
            query.append(" AND users.full_name LIKE ?");
            params.add("%" + search + "%");
        }
        if (specialty != null && !specialty.trim().isEmpty()) {
            query.append(" AND doctor.spesialist = ?");
            params.add(specialty);
        }
        if (location != null && !location.trim().isEmpty() && !location.equals("0")) {
            query.append(" AND doctor.subsidiary_id = ?");
            params.add(Integer.parseInt(location));
        }

        try {
            connect();
            PreparedStatement ps = con.prepareStatement(query.toString());
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            disconnect();
        }
        return count;
    }

    public Doctor getDoctorProfile(int userId) {
        // Gunakan LEFT JOIN agar data tetap muncul meski subsidiary_id masih 0/null
        String sql = "SELECT u.*, d.spesialist, d.description, d.phone, d.subsidiary_id "
                + "FROM users u JOIN doctor d ON u.user_id = d.user_id "
                + "LEFT JOIN subsidiary s ON d.subsidiary_id = s.subsidiary_id WHERE u.user_id = ?";
        try {
            connect();
            if (con == null) {
                return null;
            }
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return toModel(rs); // Mapping ke object Doctor
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            disconnect();
        }
        return null;
    }

    // Tambahkan atau perbarui method ini di DoctorDAO.java
    public Doctor getDoctorById(int userId) {
        Doctor d = null;
        // Query ini menggabungkan tabel users, doctor, dan subsidiary (untuk nama cabang)
        String sql = "SELECT u.*, d.spesialist, d.description, d.phone, d.subsidiary_id, s.name AS subsidiary_name "
                + "FROM users u "
                + "LEFT JOIN doctor d ON u.user_id = d.user_id "
                + "LEFT JOIN subsidiary s ON d.subsidiary_id = s.subsidiary_id "
                + "WHERE u.user_id = ?";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                d = new Doctor();
                // Mapping dari tabel Users
                d.setUserId(rs.getInt("user_id"));
                d.setFullName(rs.getString("full_name"));
                d.setEmail(rs.getString("email"));
                d.setPassword(rs.getString("password")); // Diperlukan untuk validasi update
                d.setGender(rs.getString("gender"));
                d.setBirthDate(rs.getDate("birth_date"));
                d.setImagePath(rs.getString("image_path"));

                // Mapping dari tabel Doctor
                d.setSpecialist(rs.getString("spesialist"));
                d.setDescription(rs.getString("description"));
                d.setPhone(rs.getString("phone"));
                d.setSubsidiaryId(rs.getInt("subsidiary_id"));

                // Simpan nama cabang sementara di objek (bisa ditambahkan field transient di model atau dihandle di JSP)
                // Untuk sekarang kita ambil ID-nya saja yang penting.
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            disconnect();
        }
        return d;
    }

    // Tambahkan method ini di dalam class DoctorDAO
    public boolean updateProfile(Doctor d, String newPassword) {
        // 1. Update Tabel Users (Data Login & Pribadi)
        String sqlUser = (newPassword != null && !newPassword.isEmpty())
                ? "UPDATE users SET full_name=?, gender=?, birth_date=?, image_path=?, password=? WHERE user_id=?"
                : "UPDATE users SET full_name=?, gender=?, birth_date=?, image_path=? WHERE user_id=?";

        // 2. Update Tabel Doctor (Data Spesialis & Cabang)
        String sqlDoc = "UPDATE doctor SET spesialist=?, description=?, phone=?, subsidiary_id=? WHERE user_id=?";

        try {
            connect();
            con.setAutoCommit(false); // Mulai Transaksi

            // Eksekusi Update Users
            PreparedStatement ps1 = con.prepareStatement(sqlUser);
            ps1.setString(1, d.getFullName());
            ps1.setString(2, d.getGender());
            ps1.setDate(3, (d.getBirthDate() != null) ? new java.sql.Date(d.getBirthDate().getTime()) : null);
            ps1.setString(4, d.getImagePath());

            if (newPassword != null && !newPassword.isEmpty()) {
                // Hash password menggunakan BCrypt
                String hashedPassword = org.mindrot.jbcrypt.BCrypt.hashpw(newPassword, org.mindrot.jbcrypt.BCrypt.gensalt(12));
                ps1.setString(5, hashedPassword);
                ps1.setInt(6, d.getUserId());
            } else {
                ps1.setInt(5, d.getUserId());
            }
            ps1.executeUpdate();

            // Eksekusi Update Doctor
            PreparedStatement ps2 = con.prepareStatement(sqlDoc);
            ps2.setString(1, d.getSpecialist());
            ps2.setString(2, d.getDescription());
            ps2.setString(3, d.getPhone());

            if (d.getSubsidiaryId() > 0) {
                ps2.setInt(4, d.getSubsidiaryId());
            } else {
                ps2.setNull(4, java.sql.Types.INTEGER);
            }

            ps2.setInt(5, d.getUserId());
            ps2.executeUpdate();

            con.commit(); // Simpan Perubahan
            return true;
        } catch (SQLException e) {
            try {
                con.rollback();
            } catch (SQLException ex) {
            }
            e.printStackTrace();
            return false;
        } finally {
            disconnect();
        }
    }
}
