package DAO;

import Config.DBConnection;
import Models.Reservation;
import java.sql.*;
import java.util.ArrayList;

public class ReservationDAO extends DBConnection<Reservation> {

    public ReservationDAO() {
        this.table = "reservation";
        this.primaryKey = "reservation_id";
    }

    @Override
    public Reservation toModel(ResultSet rs) {
        try {
            Reservation r = new Reservation();
            r.setReservationId(rs.getInt("reservation_id"));
            r.setPatientId(rs.getInt("patient_id"));
            r.setDoctorId(rs.getInt("doctor_id"));
            r.setSubsidiaryId(rs.getInt("subsidiary_id"));
            r.setServicesId(rs.getInt("services_id"));
            r.setPhone(rs.getString("phone"));
            r.setEmail(rs.getString("email"));
            r.setReservationDate(rs.getDate("reservation_date"));
            r.setReservationTime(rs.getString("reservation_time"));
            r.setNote(rs.getString("note"));
            r.setStatus(rs.getString("status"));

            try {
                r.setPatientName(rs.getString("patient_name"));
            } catch (SQLException e) {
            }
            try {
                r.setDoctorName(rs.getString("doctor_name"));
            } catch (SQLException e) {
            }
            try {
                r.setSubsidiaryName(rs.getString("subsidiary_name"));
            } catch (SQLException e) {
            }
            try {
                r.setServiceName(rs.getString("service_name"));
            } catch (SQLException e) {
            }

            return r;
        } catch (SQLException e) {
            return null;
        }
    }

    // Filter dinamis untuk Riwayat Reservasi
    public ArrayList<Reservation> getFilteredReservations(String startDate, String endDate, String doctorId, String status) {
        ArrayList<Reservation> list = new ArrayList<>();
        StringBuilder query = new StringBuilder(
                "SELECT r.*, u_pat.full_name AS patient_name, u_doc.full_name AS doctor_name, "
                + "s.name AS service_name, sub.name AS subsidiary_name "
                + "FROM reservation r "
                + "JOIN users u_pat ON r.patient_id = u_pat.user_id "
                + "JOIN users u_doc ON r.doctor_id = u_doc.user_id "
                + "JOIN services s ON r.services_id = s.services_id "
                + "JOIN subsidiary sub ON r.subsidiary_id = sub.subsidiary_id "
                + "WHERE 1=1 "
        );

        if (startDate != null && !startDate.isEmpty() && endDate != null && !endDate.isEmpty()) {
            query.append(" AND r.reservation_date BETWEEN ? AND ? ");
        }
        if (doctorId != null && !doctorId.isEmpty() && !doctorId.equals("0")) {
            query.append(" AND r.doctor_id = ? ");
        }
        if (status != null && !status.isEmpty() && !status.equals("All")) {
            query.append(" AND r.status = ? ");
        }

        query.append(" ORDER BY r.reservation_date DESC, r.reservation_time ASC");

        try {
            connect();
            if (con == null) {
                return list;
            }
            PreparedStatement ps = con.prepareStatement(query.toString());
            int idx = 1;
            if (startDate != null && !startDate.isEmpty() && endDate != null && !endDate.isEmpty()) {
                ps.setString(idx++, startDate);
                ps.setString(idx++, endDate);
            }
            if (doctorId != null && !doctorId.isEmpty() && !doctorId.equals("0")) {
                ps.setInt(idx++, Integer.parseInt(doctorId));
            }
            if (status != null && !status.isEmpty() && !status.equals("All")) {
                ps.setString(idx++, status);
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

    public boolean update(Reservation r) {
        String sql = "UPDATE reservation SET doctor_id=?, subsidiary_id=?, services_id=?, reservation_date=?, "
                + "reservation_time=?, status=?, note=? WHERE reservation_id=?";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, r.getDoctorId());
            ps.setInt(2, r.getSubsidiaryId());
            ps.setInt(3, r.getServicesId());
            ps.setDate(4, new java.sql.Date(r.getReservationDate().getTime()));
            ps.setString(5, r.getReservationTime());
            ps.setString(6, r.getStatus());
            ps.setString(7, r.getNote());
            ps.setInt(8, r.getReservationId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            disconnect();
        }
    }

    public boolean createReservation(Reservation r) {
        String sql = "INSERT INTO reservation (patient_id, doctor_id, subsidiary_id, services_id, phone, email, reservation_date, reservation_time, note, status) VALUES (?,?,?,?,?,?,?,?,?,?)";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, r.getPatientId());
            ps.setInt(2, r.getDoctorId());
            ps.setInt(3, r.getSubsidiaryId());
            ps.setInt(4, r.getServicesId());
            ps.setString(5, r.getPhone());
            ps.setString(6, r.getEmail());
            ps.setDate(7, new java.sql.Date(r.getReservationDate().getTime()));
            ps.setString(8, r.getReservationTime());
            ps.setString(9, r.getNote());
            ps.setString(10, r.getStatus() != null ? r.getStatus() : "Pending");
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            disconnect();
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM reservation WHERE reservation_id=?";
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

    public ArrayList<Reservation> getTodayReservationsByDoctor(int doctorId) {
        ArrayList<Reservation> list = new ArrayList<>();
        String sql = "SELECT r.*, u.full_name AS patient_name, s.name AS service_name "
                + "FROM reservation r "
                + "JOIN users u ON r.patient_id = u.user_id "
                + "JOIN services s ON r.services_id = s.services_id "
                + "WHERE r.doctor_id = ? AND r.reservation_date = CURDATE() "
                + "ORDER BY r.reservation_time ASC";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, doctorId);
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

    public int countTodayAppointments(int doctorId) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM reservation WHERE doctor_id = ? AND reservation_date = CURDATE()";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, doctorId);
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

    public int countPatientsServed(int doctorId) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM reservation WHERE doctor_id = ? AND status = 'Completed'";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, doctorId);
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

    public int countOngoingPatients(int doctorId) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM reservation WHERE doctor_id = ? AND status = 'Ongoing'";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, doctorId);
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

    public boolean updateStatus(int reservationId, String newStatus) {
        String sql = "UPDATE reservation SET status = ? WHERE reservation_id = ?";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, newStatus);
            ps.setInt(2, reservationId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            disconnect();
        }
    }

    public ArrayList<Reservation> getAllReservationsByDoctor(int doctorId) {
        ArrayList<Reservation> list = new ArrayList<>();
        // Mengambil data reservasi gabungan dengan tabel users (pasien) dan services
        String sql = "SELECT r.*, u.full_name AS patient_name, s.name AS service_name "
                + "FROM reservation r "
                + "JOIN users u ON r.patient_id = u.user_id "
                + "JOIN services s ON r.services_id = s.services_id "
                + "WHERE r.doctor_id = ? "
                + "ORDER BY r.reservation_date DESC, r.reservation_time DESC";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, doctorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(toModel(rs)); // Menggunakan mapping toModel yang sudah ada
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            disconnect();
        }
        return list;
    }

    public Reservation getReservationById(int id) {
        String sql = "SELECT r.*, u.full_name AS patient_name, s.name AS service_name "
                + "FROM reservation r JOIN users u ON r.patient_id = u.user_id "
                + "JOIN services s ON r.services_id = s.services_id WHERE r.reservation_id = ?";
        try {
            connect();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return toModel(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            disconnect();
        }
        return null;
    }
}
