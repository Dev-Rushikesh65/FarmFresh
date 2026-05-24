import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.nio.file.Files;
import java.nio.file.Paths;

public class InitDB {
    public static void main(String[] args) {
        String baseUrl = "jdbc:postgresql://localhost:5433/";
        String user = "postgres";
        String password = "root";

        try {
            Class.forName("org.postgresql.Driver");
            
            // Connect to default 'postgres' database to create 'farmfresh'
            try (Connection conn = DriverManager.getConnection(baseUrl + "postgres", user, password);
                 Statement stmt = conn.createStatement()) {
                System.out.println("Connected to postgres database. Creating farmfresh database...");
                // Check if exists first (PostgreSQL doesn't support IF NOT EXISTS for CREATE DATABASE, so we catch exception)
                try {
                    stmt.executeUpdate("CREATE DATABASE farmfresh");
                    System.out.println("Database 'farmfresh' created successfully.");
                } catch (Exception e) {
                    System.out.println("Database 'farmfresh' already exists or could not be created: " + e.getMessage());
                }
            }

            // Connect to 'farmfresh' database and run schema
            try (Connection conn = DriverManager.getConnection(baseUrl + "farmfresh", user, password);
                 Statement stmt = conn.createStatement()) {
                System.out.println("Connected to farmfresh database. Running schema.sql...");
                String schemaSql = new String(Files.readAllBytes(Paths.get("src/main/resources/schema.sql")));
                stmt.execute(schemaSql);
                System.out.println("Schema created successfully!");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
