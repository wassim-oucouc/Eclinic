package org.example.eclincprojet.util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordCrypt {

    public static String hashPassword(String Textpassword){
        return BCrypt.hashpw(Textpassword,BCrypt.gensalt());
    }

    public static Boolean checkpassword(String TextPassword , String hashpassword){
        return BCrypt.checkpw(TextPassword,hashpassword);
    }
}
