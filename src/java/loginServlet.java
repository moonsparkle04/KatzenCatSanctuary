

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import util.DBConnection;

//@WebServlet("/loginServlet")
public class loginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // If someone visits /loginServlet directly, send them to the login form page
        request.getRequestDispatcher("/login.jsp").forward(request, response); 
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String selectedRole = request.getParameter("role");

        // 1. Defend against empty input data entries
        if (email == null || password == null || selectedRole == null || 
            email.trim().isEmpty() || password.trim().isEmpty() || selectedRole.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        String sql = "SELECT userID, fullname, password, role FROM user WHERE email = ?";

        // 2. Try-with-resources handles safe automatic closing of DB connections
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email.trim());
            
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    request.setAttribute("error", "User not found.");
                    request.getRequestDispatcher("/login.jsp").forward(request, response);
                    return;
                }

                String dbPassword = rs.getString("password");
                String dbRole = rs.getString("role").trim();

                if (!password.equals(dbPassword)) {
                    request.setAttribute("error", "Invalid password.");
                    request.getRequestDispatcher("/login.jsp").forward(request, response);
                    return;
                }

                if (!dbRole.equalsIgnoreCase(selectedRole.trim())) {
                    request.setAttribute("error", "Role mismatch.");
                    request.getRequestDispatcher("/login.jsp").forward(request, response);
                    return;
                }

                // 3. Setup user session state variables
                HttpSession session = request.getSession(true);
                session.setAttribute("userID", rs.getInt("userID"));
                session.setAttribute("fullname", rs.getString("fullname"));
                session.setAttribute("role", dbRole);
                session.setAttribute("email", email.trim());

                // 4. Role-based routing
                if (dbRole.equalsIgnoreCase("User(Public)")) {
                    response.sendRedirect(request.getContextPath() +"/user-homepage.jsp");
                } else if (dbRole.equalsIgnoreCase("Sanctuary Staff")) {
                    response.sendRedirect(request.getContextPath() +"/cat.jsp");
                } else if (dbRole.equalsIgnoreCase("Sanctuary Manager")) {
                    response.sendRedirect(request.getContextPath() +"/managerOverview");
                } else {
                    request.setAttribute("error", "Unknown role defined in system.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }
            }

        } catch (SQLException e) {
            // Log details down inside your IDE server terminal window to verify exact root causes
            System.err.println("Database Access Error in loginServlet: " + e.getMessage());
            e.printStackTrace(); 
            
            request.setAttribute("error", "Database connection error. Please verify your MySQL server status.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } catch (Exception e) {
            System.err.println("General Application Error in loginServlet: " + e.getMessage());
            e.printStackTrace();
            
            request.setAttribute("error", "System error: " + e.getMessage());
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}