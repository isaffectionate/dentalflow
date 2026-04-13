package Models;

import java.util.Date;

public class Doctor extends Users {

    private String specialist;
    private int subsidiaryId;
    private String description;
    private String phone;

    public Doctor() {
    }

    // Constructor Lengkap menyesuaikan urutan di Users
    public Doctor(int userId, String email, String password, String fullName, String gender, Date birthDate, UserRoles role, String imagePath, boolean login, String specialist, int subsidiaryId, String description, String phone) {
        super(userId, email, password, fullName, gender, birthDate, role, imagePath, login);
        this.specialist = specialist;
        this.subsidiaryId = subsidiaryId;
        this.description = description;
        this.phone = phone; // TAMBAHAN BARU
    }

    // Getters & Setters
    public String getSpecialist() {
        return specialist;
    }

    public void setSpecialist(String specialist) {
        this.specialist = specialist;
    }

    public int getSubsidiaryId() {
        return subsidiaryId;
    }

    public void setSubsidiaryId(int subsidiaryId) {
        this.subsidiaryId = subsidiaryId;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }
}
