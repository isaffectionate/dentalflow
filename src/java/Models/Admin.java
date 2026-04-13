package Models;

import java.util.Date;

public class Admin extends Users {
    // Tabel admin hanya berisi user_id, tidak ada kolom tambahan
    
    public Admin() {
        super();
        this.roleId = UserRoles.ADMIN;
    }

    public Admin(int userId, String email, String password, String fullName, String gender, Date birthDate, UserRoles role, String imagePath, boolean login) {
        super(userId, email, password, fullName, gender, birthDate, role, imagePath, login);
    }
}