

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.user; // Changed from registerApplication to use your user model
import util.DBConnection;

//@WebServlet("/userProfileServlet")
public class userProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }
        
        String loggedInUser = ((String) session.getAttribute("email")).trim();

        try (Connection conn = util.DBConnection.getConnection()) {
            String sql = "SELECT fullname, username, email, phoneNumber, emergencyPhone, address FROM user WHERE email = ?";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, loggedInUser);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        // Using your proper user model class
                        user userObj = new user();
                        userObj.setFullname(rs.getString("fullname"));
                        userObj.setUsername(rs.getString("username"));
                        userObj.setEmail(rs.getString("email"));
                        userObj.setPhoneNumber(rs.getString("phoneNumber"));
                        userObj.setEmergencyPhone(rs.getString("emergencyPhone"));
                        userObj.setAddress(rs.getString("address"));

                        // This makes it visible to ${user.property} in JSP
                        request.setAttribute("user", userObj);
                    } else {
                        System.out.println("USER NOT FOUND IN DATABASE: " + loggedInUser);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        request.getRequestDispatcher("userProfile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }
        
        String loggedInUser = (String) session.getAttribute("email");

        String phone = request.getParameter("phoneNumber");
        String emergency = request.getParameter("emergencyPhone");
        String address = request.getParameter("address");

        try (Connection conn = util.DBConnection.getConnection()) {
            String sql = "UPDATE user SET phoneNumber = ?, emergencyPhone = ?, address = ? WHERE email = ?";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, phone);
                ps.setString(2, emergency);
                ps.setString(3, address);
                ps.setString(4, loggedInUser);

                if (ps.executeUpdate() > 0) {
                    response.sendRedirect("userProfileServlet?status=success");
                } else {
                    response.sendRedirect("userProfileServlet?status=error");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("userProfileServlet?status=error");
        }
    }
}