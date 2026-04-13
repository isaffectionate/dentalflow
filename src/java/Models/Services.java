package Models;

import java.text.NumberFormat;
import java.util.Locale;

public class Services {
    private int servicesId;
    private String name;
    private String description;
    private String priceMin;
    private String priceMax;
    private String imagePath;

    public Services() {}

    public Services(int id, String name, String desc, String min, String max, String path) {
        this.servicesId = id; 
        this.name = name; 
        this.description = desc;
        this.priceMin = min; 
        this.priceMax = max; 
        this.imagePath = path;
    }

    // Getters
    public int getServicesId() { return servicesId; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public String getPriceMin() { return priceMin; }
    public String getPriceMax() { return priceMax; }
    public String getImagePath() { return imagePath; }
    
    // Setters
    public void setServicesId(int servicesId) { this.servicesId = servicesId; }
    public void setName(String name) { this.name = name; }
    public void setDescription(String description) { this.description = description; }
    public void setPriceMin(String priceMin) { this.priceMin = priceMin; }
    public void setPriceMax(String priceMax) { this.priceMax = priceMax; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }

    public String formatRupiah(String nominal) {
        try {
            double amount = Double.parseDouble(nominal);
            NumberFormat kurensiIndonesia = NumberFormat.getCurrencyInstance(new Locale("id", "ID"));
            String result = kurensiIndonesia.format(amount);
            // Hilangkan "Rp" dan ",00" jika ingin angka saja (Optional)
            return result.replace("Rp", "").replace(",00", "").trim(); 
        } catch (Exception e) {
            return nominal; // Jika error, kembalikan aslinya
        }
    }

    // Update getPriceRange agar memanggil formatter
    public String getPriceRange() {
        return "Rp " + formatRupiah(priceMin) + " - Rp " + formatRupiah(priceMax);
    }
}