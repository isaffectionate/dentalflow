package Models;
import java.util.Date;

public class Users {
    protected int userId; // Tambahkan ini
    protected String email;
    protected String password;
    protected String fullName;
    protected String gender;
    protected Date birthDate;
    protected UserRoles roleId;
    protected String imagePath; // Tambahkan ini
    protected boolean login;

    public Users() {}

    public Users(int userId, String email, String password, String fullName, String gender, Date birthDate, UserRoles roleId, String imagePath, boolean login) {
        this.userId = userId;
        this.email = email;
        this.password = password;
        this.fullName = fullName;
        this.gender = gender;
        this.birthDate = birthDate;
        this.roleId = roleId;
        this.imagePath = imagePath;
        this.login = login;
    }

    public Users(int userId) {
        this.userId = userId;
    }

    public Users(int userId, String email) {
        this.userId = userId;
        this.email = email;
    }

    public Users(int userId, String email, String password) {
        this.userId = userId;
        this.email = email;
        this.password = password;
    }

    public Users(int userId, String email, String password, String fullName) {
        this.userId = userId;
        this.email = email;
        this.password = password;
        this.fullName = fullName;
    }

    public Users(int userId, String email, String password, String fullName, String gender) {
        this.userId = userId;
        this.email = email;
        this.password = password;
        this.fullName = fullName;
        this.gender = gender;
    }

    public Users(int userId, String email, String password, String fullName, String gender, Date birthDate) {
        this.userId = userId;
        this.email = email;
        this.password = password;
        this.fullName = fullName;
        this.gender = gender;
        this.birthDate = birthDate;
    }

    public Users(int userId, String email, String password, String fullName, String gender, Date birthDate, UserRoles roleId) {
        this.userId = userId;
        this.email = email;
        this.password = password;
        this.fullName = fullName;
        this.gender = gender;
        this.birthDate = birthDate;
        this.roleId = roleId;
    }

    public Users(int userId, String email, String password, String fullName, String gender, Date birthDate, UserRoles roleId, String imagePath) {
        this.userId = userId;
        this.email = email;
        this.password = password;
        this.fullName = fullName;
        this.gender = gender;
        this.birthDate = birthDate;
        this.roleId = roleId;
        this.imagePath = imagePath;
    }
    
    // Getter dan Setter
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }
    public Date getBirthDate() { return birthDate; }
    public void setBirthDate(Date birthDate) { this.birthDate = birthDate; }
    public UserRoles getRole() { return roleId; }
    public void setRole(UserRoles roleId) { this.roleId = roleId; }
    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
    public boolean isLogin() { return login; }
    public void setLogin(boolean login) { this.login = login; }

    public boolean isAdmin() { return roleId == UserRoles.ADMIN; }
    public boolean isDoctor() { return roleId == UserRoles.DOCTOR; }
    public boolean isPatient() { return roleId == UserRoles.PATIENT; }
}