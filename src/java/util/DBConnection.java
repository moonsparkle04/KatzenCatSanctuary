package util;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException; // Added missing import

/**
 *
 * @author user-pc
 */
public class DBConnection {

    private static final String DB_URL  = "jdbc:mysql://localhost:3306/katzen";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "root";
    private static final String DRIVERNAME = "com.mysql.cj.jdbc.Driver";
    
    public static Connection getConnection() throws Exception {
        Connection conn = null; // Defined out here so it can be returned safely
        
        try {
            Class.forName(DRIVERNAME);
                
            try {
                conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            }
            catch(SQLException ex) {
                System.out.println(ex.getMessage());
            }
        }
        catch(ClassNotFoundException ex) {
            System.out.println(ex.getMessage() + "not found!");
        }

        return conn;
    }
}