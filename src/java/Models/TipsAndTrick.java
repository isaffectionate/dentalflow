package Models;

import java.util.Date;

public class TipsAndTrick {
    private int tipsId;
    private String title;
    private String imagePath;
    private boolean isActive;
    private Date startDate;
    private Date endDate;

    public TipsAndTrick() {}

    public TipsAndTrick(int tipsId, String title, String imagePath, boolean isActive, Date startDate, Date endDate) {
        this.tipsId = tipsId;
        this.title = title;
        this.imagePath = imagePath;
        this.isActive = isActive;
        this.startDate = startDate;
        this.endDate = endDate;
    }

    // Getter dan Setter
    public int getTipsId() { return tipsId; }
    public void setTipsId(int tipsId) { this.tipsId = tipsId; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
    public boolean isIsActive() { return isActive; }
    public void setIsActive(boolean isActive) { this.isActive = isActive; }
    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }
    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }
}