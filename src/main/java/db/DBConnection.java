package db;

import java.sql.Connection;
import java.sql.DriverManager;   // ✅ IMPORTANT
import java.sql.SQLException;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
            		"jdbc:mysql://127.0.0.1:3306/resolvenow?useSSL=false&serverTimezone=UTC",
                "root",
                ""
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}