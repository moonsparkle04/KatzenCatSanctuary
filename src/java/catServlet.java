

import dao.catDAO;
import model.cat;
import util.DBConnection;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

//@WebServlet("/catProfiles")
@javax.servlet.annotation.MultipartConfig(maxFileSize = 1024 * 1024 * 5)
public class catServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String UPLOAD_DIR = "C:\\katzen_storage\\cat";    
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("[DEBUG] --- Entering doGet ---");
        catDAO dao = new catDAO();
        List<cat> cats = new ArrayList<>();
        String action = request.getParameter("action");
        String query = request.getParameter("query");

        // Display uploaded cat image from C:\katzen_storage\cat.
        // The image folder is outside the web project, so the browser cannot read it directly.
        // This servlet streams the image file to the browser using:
        // /catProfiles?action=viewImage&file=filename.jpg
        if ("viewImage".equals(action)) {
            String file = request.getParameter("file");

            if (file == null || file.trim().isEmpty()) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            File imageFile = new File(UPLOAD_DIR, new File(file).getName());

            if (!imageFile.exists() || !imageFile.isFile()) {
                response.sendRedirect(request.getContextPath() + "/images/default-cat.png");
                return;
            }

            String mime = getServletContext().getMimeType(imageFile.getName());
            if (mime == null) {
                mime = "application/octet-stream";
            }

            response.setContentType(mime);
            response.setContentLength((int) imageFile.length());

            try (java.io.FileInputStream in = new java.io.FileInputStream(imageFile);
                 java.io.OutputStream out = response.getOutputStream()) {

                byte[] buffer = new byte[8192];
                int bytesRead;

                while ((bytesRead = in.read(buffer)) != -1) {
                    out.write(buffer, 0, bytesRead);
                }
            }

            return;
        }

        try {
            // 1. HANDLE DELETE FIRST
            if ("delete".equals(action)) {
                String catIDParam = request.getParameter("id");
                if (catIDParam != null && !catIDParam.trim().isEmpty()) {
                    int catID = Integer.parseInt(catIDParam.trim());
                    dao.deleteCat(catID);
                    response.sendRedirect(request.getContextPath() + "/catProfiles");
                    return; 
                }
            }

            // 2. DATABASE FETCHING LOGIC (Switched cleanly to DBConnection utility)
            try (Connection conn = DBConnection.getConnection()) {
                PreparedStatement ps;

                if ("search".equals(action) && query != null && !query.trim().isEmpty()) {
                    String sql = "SELECT * FROM cat WHERE catName LIKE ? OR catBreed LIKE ? OR catID LIKE ?";
                    ps = conn.prepareStatement(sql);
                    String searchPattern = "%" + query.trim() + "%";
                    ps.setString(1, searchPattern);
                    ps.setString(2, searchPattern);
                    ps.setString(3, searchPattern);
                } else {
                    String sql = "SELECT * FROM cat";
                    ps = conn.prepareStatement(sql);
                }

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        cat catt = new cat();
                        catt.setCatID(rs.getInt("catID"));
                        catt.setCatName(rs.getString("catName"));
                        catt.setCatAge(rs.getInt("catAge"));
                        catt.setCatGender(rs.getString("catGender"));
                        catt.setCatBreed(rs.getString("catBreed"));
                        catt.setCatStatus(rs.getString("catStatus"));
                        catt.setHealthCondition(rs.getString("healthCondition"));
                        catt.setCatBehavior(rs.getString("catBehavior"));
                        catt.setVaccineStatus(rs.getString("vaccineStatus"));
                        catt.setSpayedNeutered(rs.getString("spayedNeutered"));
                        catt.setCatImage(rs.getString("catImage"));
                        cats.add(catt);
                    }
                }
                ps.close();

                // Capacity Metric Query
                int currentCatCount = 0;
                String countSql = "SELECT COUNT(*) FROM cat";
                try (PreparedStatement countStmt = conn.prepareStatement(countSql);
                     ResultSet countRs = countStmt.executeQuery()) {
                    if (countRs.next()) {
                        currentCatCount = countRs.getInt(1);
                    }
                }

                request.setAttribute("cats", cats);
                request.setAttribute("currentCatCount", currentCatCount);
                request.setAttribute("maxCapacity", 80);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("cat.jsp").forward(request, response);
    }
     
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        if (ServletFileUpload.isMultipartContent(request)) {
            try {
                DiskFileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                List<FileItem> formItems = upload.parseRequest(request);
                
                Map<String, String> formFields = new HashMap<>();
                FileItem imageFileItem = null;

                // Safely parse multipart parameters without getting null from request.getParameter
                for (FileItem item : formItems) {
                    if (item.isFormField()) {
                        formFields.put(item.getFieldName(), item.getString("UTF-8"));
                    } else {
                        if ("catImage".equals(item.getFieldName()) && item.getSize() > 0) {
                            imageFileItem = item;
                        }
                    }
                }

                String action = formFields.get("action");
                String fileName = "";

                // Process image file saving if provided
                if (imageFileItem != null) {
                    File uploadDir = new File(UPLOAD_DIR);
                    if (!uploadDir.exists()) {
                        uploadDir.mkdirs();
                    }
                    fileName = new File(imageFileItem.getName()).getName();
                    File storeFile = new File(uploadDir, fileName);
                    imageFileItem.write(storeFile);
                }

                // Execute transactions using the central DBConnection instance
                try (Connection conn = DBConnection.getConnection()) {
                    
                    if ("create".equals(action)) {
                        String sql = "INSERT INTO cat (catName, catAge, catGender, catBreed, catStatus, healthCondition, catBehavior, vaccineStatus, spayedNeutered, catImage) VALUES (?,?,?,?,?,?,?,?,?,?)";
                        try (PreparedStatement ps = conn.prepareStatement(sql)) {
                            ps.setString(1, formFields.get("catName"));
                            ps.setInt(2, Integer.parseInt(formFields.get("catAge")));
                            ps.setString(3, formFields.get("catGender"));
                            ps.setString(4, formFields.get("catBreed"));
                            ps.setString(5, formFields.get("catStatus"));
                            ps.setString(6, formFields.get("healthCondition"));
                            ps.setString(7, formFields.get("catBehavior"));
                            ps.setString(8, formFields.get("vaccineStatus"));
                            ps.setString(9, formFields.get("spayedNeutered"));
                            ps.setString(10, fileName);
                            ps.executeUpdate();
                        }
                    } 
                    else if ("update".equals(action)) {
                        int catID = Integer.parseInt(formFields.get("catID"));
                        
                        // Fallback block: If no new profile photo was chosen, retain the current one
                        if (fileName.isEmpty()) {
                            String selectImgSql = "SELECT catImage FROM cat WHERE catID = ?";
                            try (PreparedStatement selectStmt = conn.prepareStatement(selectImgSql)) {
                                selectStmt.setInt(1, catID);
                                try (ResultSet rs = selectStmt.executeQuery()) {
                                    if (rs.next()) {
                                        fileName = rs.getString("catImage");
                                    }
                                }
                            }
                        }

                        String sql = "UPDATE cat SET catName=?, catAge=?, catGender=?, catBreed=?, catStatus=?, healthCondition=?, catBehavior=?, vaccineStatus=?, spayedNeutered=?, catImage=? WHERE catID=?";
                        try (PreparedStatement ps = conn.prepareStatement(sql)) {
                            ps.setString(1, formFields.get("catName"));
                            ps.setInt(2, Integer.parseInt(formFields.get("catAge")));
                            ps.setString(3, formFields.get("catGender"));
                            ps.setString(4, formFields.get("catBreed"));
                            ps.setString(5, formFields.get("catStatus"));
                            ps.setString(6, formFields.get("healthCondition"));
                            ps.setString(7, formFields.get("catBehavior"));
                            ps.setString(8, formFields.get("vaccineStatus"));
                            ps.setString(9, formFields.get("spayedNeutered"));
                            ps.setString(10, fileName);
                            ps.setInt(11, catID); // Index 11 maps to the conditional primary key
                            
                            ps.executeUpdate();
                        }
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect(request.getContextPath() + "/catProfiles");
    }
}