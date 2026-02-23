package db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private static final String URL =
            "jdbc:mysql://localhost:3306/tienda?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "12345678"; // <-- cambia esto

    public static Connection getConnection() throws SQLException {
        // En versiones nuevas del driver no siempre es necesario, pero ayuda:
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("No se encontró el Driver de MySQL", e);
        }
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
