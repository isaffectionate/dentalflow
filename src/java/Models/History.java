package Models;

import java.sql.Date;
import java.sql.Time;

public class History {
    private int historyId;
    private int patientId;
    private int doctorId;
    private int servicesId;
    private int subsidiaryId;
    private Date date;
    private Time time;
    private String result;
    private String note;
    private String imagePath;  // Foto 1
    private String imagePath2; // Foto 2 (Baru)
    private String imagePath3; // Foto 3 (Baru)
    private String status;

    // Constructor Kosong
    public History() {}

    // --- Getter & Setter Lengkap ---
    public int getHistoryId() { return historyId; }
    public void setHistoryId(int historyId) { this.historyId = historyId; }

    public int getPatientId() { return patientId; }
    public void setPatientId(int patientId) { this.patientId = patientId; }

    public int getDoctorId() { return doctorId; }
    public void setDoctorId(int doctorId) { this.doctorId = doctorId; }

    public int getServicesId() { return servicesId; }
    public void setServicesId(int servicesId) { this.servicesId = servicesId; }

    public int getSubsidiaryId() { return subsidiaryId; }
    public void setSubsidiaryId(int subsidiaryId) { this.subsidiaryId = subsidiaryId; }

    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }

    public Time getTime() { return time; }
    public void setTime(Time time) { this.time = time; }

    public String getResult() { return result; }
    public void setResult(String result) { this.result = result; }

    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }

    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }

    public String getImagePath2() { return imagePath2; }
    public void setImagePath2(String imagePath2) { this.imagePath2 = imagePath2; }

    public String getImagePath3() { return imagePath3; }
    public void setImagePath3(String imagePath3) { this.imagePath3 = imagePath3; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}