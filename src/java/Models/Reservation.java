package Models;
import java.util.Date;

public class Reservation {
    private int reservationId;
    private int patientId;
    private int doctorId;
    private int subsidiaryId;
    private int servicesId;
    private String phone;
    private String email;
    private Date reservationDate;
    private String reservationTime;
    private String note;
    private String status;
    
    // --- TAMBAHAN UNTUK DISPLAY ADMIN ---
    private String patientName;
    private String doctorName;
    private String subsidiaryName;
    private String serviceName;

    public Reservation() {}

    // Constructor Standar
    public Reservation(int reservationId, int patientId, int doctorId, int subsidiaryId, int servicesId, String phone, String email, Date reservationDate, String reservationTime, String note, String status) {
        this.reservationId = reservationId;
        this.patientId = patientId;
        this.doctorId = doctorId;
        this.subsidiaryId = subsidiaryId;
        this.servicesId = servicesId;
        this.phone = phone;
        this.email = email;
        this.reservationDate = reservationDate;
        this.reservationTime = reservationTime;
        this.note = note;
        this.status = status;
    }
    
    public Reservation(int reservationId, int patientId, int doctorId, int subsidiaryId, int servicesId, String phone, String email, Date reservationDate, String reservationTime, String note) {
        this.reservationId = reservationId;
        this.patientId = patientId;
        this.doctorId = doctorId;
        this.subsidiaryId = subsidiaryId;
        this.servicesId = servicesId;
        this.phone = phone;
        this.email = email;
        this.reservationDate = reservationDate;
        this.reservationTime = reservationTime;
        this.note = note;
    }

    public int getReservationId() { return reservationId; }
    public void setReservationId(int reservationId) { this.reservationId = reservationId; }

    public int getPatientId() { return patientId; }
    public void setPatientId(int patientId) { this.patientId = patientId; }

    public int getDoctorId() { return doctorId; }
    public void setDoctorId(int doctorId) { this.doctorId = doctorId; }

    public int getSubsidiaryId() { return subsidiaryId; }
    public void setSubsidiaryId(int subsidiaryId) { this.subsidiaryId = subsidiaryId; }

    public int getServicesId() { return servicesId; }
    public void setServicesId(int servicesId) { this.servicesId = servicesId; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public Date getReservationDate() { return reservationDate; }
    public void setReservationDate(Date reservationDate) { this.reservationDate = reservationDate; }

    public String getReservationTime() { return reservationTime; }
    public void setReservationTime(String reservationTime) { this.reservationTime = reservationTime; }

    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }

    // --- Getter & Setter Tambahan ---
    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }

    public String getDoctorName() { return doctorName; }
    public void setDoctorName(String doctorName) { this.doctorName = doctorName; }

    public String getSubsidiaryName() { return subsidiaryName; }
    public void setSubsidiaryName(String subsidiaryName) { this.subsidiaryName = subsidiaryName; }

    public String getServiceName() { return serviceName; }
    public void setServiceName(String serviceName) { this.serviceName = serviceName; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}