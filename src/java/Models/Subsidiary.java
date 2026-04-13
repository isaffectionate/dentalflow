package Models;

public class Subsidiary {
    private int subsidiaryId;
    private String name;
    private String address;
    private String contact;
    private String email;
    private String locationURL;
    private String imagePath; // Tambahan Baru

    public Subsidiary() {}

    // Update Constructor
    public Subsidiary(int subsidiaryId, String name, String address, String contact, String email, String locationURL, String imagePath) {
        this.subsidiaryId = subsidiaryId;
        this.name = name;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.locationURL = locationURL;
        this.imagePath = imagePath;
    }

    // Getter & Setter Baru
    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }

    // ... (Getter & Setter lama tetap sama) ...
    public int getSubsidiaryId() { return subsidiaryId; }
    public void setSubsidiaryId(int subsidiaryId) { this.subsidiaryId = subsidiaryId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getLocationURL() { return locationURL; }
    public void setLocationURL(String locationURL) { this.locationURL = locationURL; }
}