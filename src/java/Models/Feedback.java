package Models;

import java.util.Date;

public class Feedback {
    private int feedbackId;
    private int userId;         // ID Pasien (user_id di DB)
    private int doctorId;       // ID Dokter
    private int subsidiaryId;   // ID Cabang
    private String comment;     // Isi ulasan (comment di DB)
    private Date createdAt;

    // Field untuk keperluan JOIN (Tampilan)
    private String patientName;
    private String doctorName;

    public Feedback() {}

    public Feedback(int feedbackId, int userId, int doctorId, int subsidiaryId, String comment, Date createdAt) {
        this.feedbackId = feedbackId;
        this.userId = userId;
        this.doctorId = doctorId;
        this.subsidiaryId = subsidiaryId;
        this.comment = comment;
        this.createdAt = createdAt;
    }

    // --- Getters & Setters ---
    public int getFeedbackId() { return feedbackId; }
    public void setFeedbackId(int feedbackId) { this.feedbackId = feedbackId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getDoctorId() { return doctorId; }
    public void setDoctorId(int doctorId) { this.doctorId = doctorId; }

    public int getSubsidiaryId() { return subsidiaryId; }
    public void setSubsidiaryId(int subsidiaryId) { this.subsidiaryId = subsidiaryId; }

    public String getComment() { return comment; }
    public void setComment(String comment) { this.comment = comment; }

    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }

    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }

    public String getDoctorName() { return doctorName; }
    public void setDoctorName(String doctorName) { this.doctorName = doctorName; }
}