/*import dao.surrenderDAO;
import model.surrenderingApplication;
import com.google.gson.Gson; // Ensure you have the Gson library in your lib folder
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.*;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet("/testUpload")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB
    maxRequestSize = 1024 * 1024 * 15     // 15MB
)
public class testUpload extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userID") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            surrenderDAO dao = new surrenderDAO();
            List<surrenderingApplication> apps = dao.getPendingApplications();
            request.setAttribute("applications", apps);
            request.getRequestDispatcher("/surrendering.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userID") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userID = (int) session.getAttribute("userID");
        String action = request.getParameter("action");
        surrenderDAO dao = new surrenderDAO();

        // 1. Handle Delete Action
        if ("delete".equals(action)) {
            String sIDParam = request.getParameter("surrenderingID");
            if (sIDParam != null) {
                try {
                    dao.deleteByUser(Integer.parseInt(sIDParam), userID);
                } catch (Exception ex) {
                    Logger.getLogger(testUpload.class.getName()).log(Level.SEVERE, null, ex);
                }
                request.setAttribute("message", "Application deleted successfully.");
            }
            doGet(request, response);
            return;
        }

        // 2. Handle New Application Logic
        try {
            surrenderingApplication app = new surrenderingApplication();
            app.setUserID(userID);
            app.setCatName(request.getParameter("catName"));
            app.setReason(request.getParameter("reason"));
            app.setHealthCondition(request.getParameter("healthCondition"));
            app.setCatBehavior(request.getParameter("catBehavior"));
            app.setVaccineStatus(request.getParameter("vaccineStatus"));
            app.setSpayedNeutered(request.getParameter("spayedNeutered"));
            app.setAddress(request.getParameter("address"));
            app.setBreed(request.getParameter("breed"));
            app.setGender(request.getParameter("gender"));
            app.setCatAge(parseSafeInt(request.getParameter("catAge")));
            
            // Note: If your DAO uses String for phone numbers, change parseSafeInt to getParameter
            app.setPhoneNumber(parseSafeInt(request.getParameter("phoneNumber")));
            app.setEmergencyPhone(parseSafeInt(request.getParameter("emergencyPhone")));

            // --- IMPROVED IMAGE UPLOAD LOGIC ---
            Part filePart = request.getPart("healthImage"); // Matches 'name' in JSP
            if (filePart != null && filePart.getSize() > 0) {
                
                // Validate Mime Type
                String mimeType = filePart.getContentType();
                if (mimeType.startsWith("image/")) {
                    
                    // Generate unique file name to avoid overwriting
                    String extension = mimeType.substring(mimeType.lastIndexOf("/") + 1);
                    String fileName = UUID.randomUUID().toString() + "." + extension;

                    // Dynamic path inside the project's deployed folder
                    String uploadPath = getServletContext().getRealPath("/") + "uploads";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdir();

                    File file = new File(uploadDir, fileName);
                    try (InputStream input = filePart.getInputStream()) {
                        Files.copy(input, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
                    }

                    // Save just the filename to the database
                    app.setHealth_Image_Path(fileName);
                }
            }

            dao.save(app);
            request.setAttribute("message", "Application submitted successfully!");
            doGet(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            doGet(request, response);
        }
    }

    private int parseSafeInt(String value) {
        try {
            return (value != null && !value.isEmpty()) ? Integer.parseInt(value.replaceAll("[^0-9]", "")) : 0;
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}

/*
import dao.surrenderDAO;
import java.io.File;
import model.surrenderingApplication;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.util.List;
import javax.servlet.annotation.MultipartConfig;
import java.io.InputStream;
import javax.servlet.http.Part;

@WebServlet("/surrenderingServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1, // 1MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 15    // 15MB
)
public class surrenderingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userID") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            surrenderDAO dao = new surrenderDAO();
            // Fetch applications to display in the list
            List<surrenderingApplication> apps = dao.getPendingApplications();
            request.setAttribute("applications", apps);
            request.getRequestDispatcher("/surrendering.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userID") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userID = (int) session.getAttribute("userID");
        String action = request.getParameter("action");
        surrenderDAO dao = new surrenderDAO();

        try {
            // --- DELETE LOGIC ---
            if ("delete".equals(action)) {
                String sIDParam = request.getParameter("surrenderingID");
                if (sIDParam != null) {
                    dao.deleteByUser(Integer.parseInt(sIDParam), userID);
                    request.setAttribute("message", "Application deleted successfully.");
                }
                doGet(request, response);
                return;
            }

            // --- NEW APPLICATION LOGIC ---
            surrenderingApplication app = new surrenderingApplication();
            app.setUserID(userID);
            app.setCatName(request.getParameter("catName"));
            app.setReason(request.getParameter("reason"));
            app.setHealthCondition(request.getParameter("healthCondition"));
            app.setCatBehavior(request.getParameter("catBehavior"));
            app.setVaccineStatus(request.getParameter("vaccineStatus"));
            app.setSpayedNeutered(request.getParameter("spayedNeutered"));
            app.setAddress(request.getParameter("address"));
            app.setBreed(request.getParameter("breed"));
            app.setGender(request.getParameter("gender"));

            // Helper method to parse integers safely
            app.setCatAge(parseSafeInt(request.getParameter("catAge")));
            app.setPhoneNumber(parseSafeInt(request.getParameter("phoneNumber")));
            app.setEmergencyPhone(parseSafeInt(request.getParameter("emergencyPhone")));

            // --- IMAGE UPLOAD LOGIC ---
            Part filePart = request.getPart("healthImage");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName;
                fileName = filePart.getSubmittedFileName();

                // Create upload folder if it doesn't exist
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdir();

                // Save the file
                File file = new File(uploadPath, fileName);
                try (InputStream fileContent = filePart.getInputStream()) {
                    Files.copy(fileContent, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
                }

                // Store the filename in your application object
                app.setHealth_Image_Path(fileName); 
            }

            // Save everything to the DB
            dao.save(app);

            request.setAttribute("message", "Application submitted successfully!");
            doGet(request, response); // Refresh the view

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error occurred: " + e.getMessage());
            doGet(request, response);
        }
    }

    // Add this helper method inside the class to clean up the code
    private int parseSafeInt(String value) {
        try {
            return (value != null) ? Integer.parseInt(value) : 0;
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}
*/