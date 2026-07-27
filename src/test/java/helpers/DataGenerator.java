package helpers;

import java.util.UUID;

public class DataGenerator {

    public static String randomEmail() {
        return "qa_" + UUID.randomUUID() + "@test.com";
    }

    public static String randomName() {
        return "Usuario_" + UUID.randomUUID().toString().substring(0,8);
    }
}