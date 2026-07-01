/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Arrays;
import java.util.List;
import java.util.Random;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.FilenameUtils;

/**
 *
 * @author user-pc
 */
public class uploadFileController extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            if (ServletFileUpload.isMultipartContent(request)) {
                try {
                    List<FileItem> multiparts = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);
                    
                    for (FileItem item : multiparts) {
                        if (!item.isFormField()) {
                            String name = getUniqueFileName();
                            
                            try {
                                if (isImageFile(name)) {
                                    item.write(new File("/home/test/files" + File.separator + name));
                                }
                            } catch (Exception ex) {
                                System.out.println("Not an Image File");
                            }
                        }
                    }
                    request.setAttribute("message", "File Uploaded Successfully");
                    
                } catch (Exception ex) {
                    request.setAttribute("message", "File Upload failed due to " + ex);
                }
            } else {
                request.setAttribute("message", "No File found");
            }
            
        } catch (Exception ex) {
            Logger.getLogger(uploadFileController.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

    // Placeholders for your existing helper methods to prevent compilation errors
    private String getUniqueFileName() {
        Random random = new Random();
        String ext = ".jpeg";
        String filename = String.format("%d_%s", System.currentTimeMillis(), random.nextInt(100000) + ext);
        return filename;
    }

    private boolean isImageFile(String name) {
        return Arrays.asList("png", "gif", "jpg", "jpeg", "tif", "tiff", "bmp")
                .contains(FilenameUtils.getExtension(name).toLowerCase());
    }
}