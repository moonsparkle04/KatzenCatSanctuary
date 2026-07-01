package dao;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.surrenderingApplication;
import util.DBConnection;

/**
 *
 * @author LENOVO
 */
public class userDAO {
    public static Connection getConnection() {
        Connection con = null;
        try {
            // Use the updated driver for MySQL 8
            Class.forName("com.mysql.cj.jdbc.Driver");
            //con = DriverManager.getConnection("jdbc:mysql://localhost:3307/katzen", "root", "root");

        } catch (Exception e) {
            System.out.println(e);
        }
        return con;
    }
    
    /*public List<userRegister> getApplicationsByUser(int userID) throws Exception {

        List<userRegister> list = new ArrayList<>();

        String sql = "SELECT userID, fullname, email, username, password, confimedPassword,  " +
                     "FROM surrendering WHERE userID = ? ORDER BY sentTime DESC";

        Connection conn = util.DBConnection.getConnection();
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, userID);

        ResultSet rs = stmt.executeQuery();

        while (rs.next()) {
            surrenderingApplication reg = new surrenderingApplication();
            reg.setSurrenderingID(rs.getInt("surrenderingID"));
            reg.setCatName(rs.getString("catName"));
            reg.setUserID(rs.getInt("userID"));
            reg.setApplicationStatus(rs.getString("applicationStatus"));
            list.add(reg);
        }

        rs.close();
        stmt.close();
        conn.close();

        return list;
    }*/

    
}


