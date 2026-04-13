package Models;

import java.util.Date;

// Mewarisi Users agar punya field: email, password, fullName, gender, birthDate, imagePath
public class Patient extends Users {
    private String phone;

    public Patient() {}

    // Constructor Lengkap
    public Patient(int userId, String email, String password, String fullName, String gender, Date birthDate, UserRoles role, String imagePath, boolean login, String phone) {
        super(userId, email, password, fullName, gender, birthDate, role, imagePath, login);
        this.phone = phone;
    }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
}