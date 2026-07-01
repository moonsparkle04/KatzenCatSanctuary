/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

/*import model.cat;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;


/**
 *
 * @author user-pc
 
@WebServlet("/catDetails")
public class catDetailsServlet extends HttpServlet {

    private static final String DB_URL  = "jdbc:mysql://localhost:3306/katzen";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        cat catt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql = "SELECT * FROM cat WHERE catID = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                catt = new cat();
                catt.setCatID(rs.getString("catID"));
                catt.setCatName(rs.getString("catName"));
                catt.setCatAge(rs.getInt("catAge"));
                catt.setCatBreed(rs.getString("catBreed"));
                catt.setCatGender(rs.getString("catGender"));
                catt.setCatStatus(rs.getString("catStatus"));
                catt.setHealthCondition(rs.getString("healthCondition"));
                catt.setCatBehavior(rs.getString("catBehavior"));
                catt.setVaccineStatus(rs.getString("vaccineStatus"));
                catt.setSpayedNeutered(rs.getString("spayedNeutered"));
                catt.setPhoneNumber(rs.getInt("phoneNumber"));
            }

            rs.close();
            stmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("cat", catt);
        request.getRequestDispatcher("cat-details.jsp").forward(request, response);
    }
}*/
