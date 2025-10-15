import org.example.eclincprojet.util.PasswordCrypt;

public class main {


    public static void main(String[] args) {
        String passwordInput = "Pa$$w0rd!"; // mot de passe saisi
        String dbHash = "$2a$10$DBfJXmv8Wpx8/IkWtFKJyuaKGYuvaENUp9JWhNB0nKYLvtwECn36."; // hash en DB
        System.out.println(PasswordCrypt.checkpassword(passwordInput, dbHash));
    }

}
