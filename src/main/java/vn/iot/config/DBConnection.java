package vn.iot.config;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

public class DBConnection {
    private final String serverName = "localhost";
    private final String dbName = "login_mvc";
    private final String portNumber = "3306";
    private final String userID = "root";
    private final String password = "Zomboytv123@";

    public Connection getConnection() throws Exception {
        String url = "jdbc:mysql://" + serverName + ":" + portNumber + "/" + dbName
                + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Ho_Chi_Minh&characterEncoding=UTF-8";
        
        String user = this.userID;
        String pass = this.password;

        try (InputStream input = getClass().getClassLoader().getResourceAsStream("database.properties")) {
            if (input != null) {
                Properties props = new Properties();
                props.load(input);
                if (props.getProperty("db.url") != null && !props.getProperty("db.url").trim().isEmpty()) {
                    url = props.getProperty("db.url");
                }
                if (props.getProperty("db.username") != null) {
                    user = props.getProperty("db.username");
                }
                if (props.getProperty("db.password") != null) {
                    pass = props.getProperty("db.password");
                }
            }
        } catch (Exception ignored) {}

        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(url, user, pass);
    }

    public static void main(String[] args) {
        try {
            Connection conn = new DBConnection().getConnection();
            System.out.println("Kết nối CSDL MySQL thành công: " + conn);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
