package Models;

import java.util.Date;

public class StoreSetting {
    private int storeId;
    private String storeName;
    private String logoPath;
    private String description;
    private String socialMedia;
    private Date updatedAt;

    public StoreSetting() {}

    public StoreSetting(int storeId, String storeName, String logoPath, String description, String socialMedia, Date updatedAt) {
        this.storeId = storeId;
        this.storeName = storeName;
        this.logoPath = logoPath;
        this.description = description;
        this.socialMedia = socialMedia;
        this.updatedAt = updatedAt;
    }

    // Getters and Setters
    public int getStoreId() { return storeId; }
    public void setStoreId(int storeId) { this.storeId = storeId; }
    public String getStoreName() { return storeName; }
    public void setStoreName(String storeName) { this.storeName = storeName; }
    public String getLogoPath() { return logoPath; }
    public void setLogoPath(String logoPath) { this.logoPath = logoPath; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getSocialMedia() { return socialMedia; }
    public void setSocialMedia(String socialMedia) { this.socialMedia = socialMedia; }
    public Date getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Date updatedAt) { this.updatedAt = updatedAt; }
}