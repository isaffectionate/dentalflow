package Config;

import java.sql.*;
import java.util.ArrayList;

public abstract class DBConnection<E> {

    protected Connection con;
    protected Statement stmt;
    private boolean isConnected;
    private String message;

    protected String table;
    protected String primaryKey;

    // Properti Query
    protected String select = "*";
    private String where = "";
    private String join = "";
    private String otherQuery = "";

    private static final String DB_URL = "jdbc:mysql://localhost:3306/dentalflow";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    public void connect() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            stmt = con.createStatement();
            isConnected = true;
        } catch (ClassNotFoundException | SQLException e) {
            isConnected = false;
            message = e.getMessage();
        }
    }

    public void disconnect() {
        try {
            if (stmt != null) {
                stmt.close();
            }
            if (con != null) {
                con.close();
            }
        } catch (SQLException e) {
            message = e.getMessage();
        }
    }

    // --- METODE QUERY BUILDER (Tambahkan bagian ini) ---
    public void select(String select) {
        this.select = select;
    }

    public void where(String where) {
        this.where = where;
    }

    public void join(String table, String on) {
        this.join += " JOIN " + table + " ON " + on;
    }

    public void addQuery(String query) {
        this.otherQuery += " " + query;
    }

    // --- AKHIR METODE QUERY BUILDER ---
    public abstract E toModel(ResultSet rs);

    public ArrayList<E> get() {
        ArrayList<E> res = new ArrayList<>();
        try {
            this.connect();
            if (con == null || stmt == null) {
                return res;
            }
            String query = "SELECT " + select + " FROM " + table;

            // Menggabungkan bagian query jika ada
            if (join != null && !join.isEmpty()) {
                query += join;
            }
            if (where != null && !where.isEmpty()) {
                query += " WHERE " + where;
            }
            if (otherQuery != null && !otherQuery.isEmpty()) {
                query += " " + otherQuery;
            }

            ResultSet rs = stmt.executeQuery(query);
            while (rs.next()) {
                res.add(toModel(rs));
            }
        } catch (SQLException e) {
            message = e.getMessage();
        } finally {
            disconnect();
            resetQuery();
        }
        return res;
    }

    private void resetQuery() {
        select = "*";
        where = "";
        join = "";
        otherQuery = "";
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }
}
