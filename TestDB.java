import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class TestDB {
    public static void main(String[] args) {
        String URL = "jdbc:postgresql://localhost:5433/farmfresh";
        String USER = "postgres";
        String PASSWORD = "root";

        try {
            Class.forName("org.postgresql.Driver");
            try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD)) {
                System.out.println("Connection successful!");
            } catch (SQLException e) {
                System.err.println("Connection failed!");
                e.printStackTrace();
            }
        } catch (ClassNotFoundException e) {
            System.err.println("Driver not found");
        }
    }
}
