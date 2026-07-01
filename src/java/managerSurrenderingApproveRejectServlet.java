
/*import dao.surrenderDAO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.surrenderingApplication;
import com.google.gson.Gson;  // Add this import for JSON response (you may need to add Gson library to your project)

@WebServlet(urlPatterns = {"/managerSurrenderingApproveRejectServlet"})
public class managerSurrenderingApproveRejectServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        Gson gson = new Gson();

        try {
            String idStr = request.getParameter("id");
            String action = request.getParameter("action");
            
            
            // Check for invalid/missing parameters
            if (idStr == null || idStr.trim().isEmpty()) {
                out.print(gson.toJson(new ResponseMessage("error", "Invalid or missing ID")));
                out.flush();
                out.close();
                return;
            }
            if (action == null || action.trim().isEmpty()) {
                out.print(gson.toJson(new ResponseMessage("error", "Invalid or missing action")));
                out.flush();
                out.close();
                return;
            }

            int id = Integer.parseInt(idStr);
            String status = action.equals("approve") ? "APPROVED" : "REJECTED";

            surrenderDAO dao = new surrenderDAO();
            dao.updateStatus(id, status);

            out.print(gson.toJson(new ResponseMessage("success", "Status updated to " + status)));
        } catch (NumberFormatException e) {
            out.print(gson.toJson(new ResponseMessage("error", "Invalid ID format: " + e.getMessage())));
        } catch (Exception e) {
            out.print(gson.toJson(new ResponseMessage("error", "Failed to update status: " + e.getMessage())));
        } finally {
            out.flush();
            out.close();
        }
    }
    // Simple response class for JSON
    private static class ResponseMessage {
        private String status;
        private String message;

        public ResponseMessage(String status, String message) {
            this.status = status;
            this.message = message;
        }
    }
}*/
import dao.surrenderDAO;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/*@WebServlet("/managerSurrenderingApproveRejectServlet")
public class managerSurrenderingApproveRejectServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String action = request.getParameter("action");

        if (idStr == null || action == null) {
            response.sendRedirect("managerOverview.jsp?error=invalid");
            return;
        }

        if (!idStr.matches("\\d+")) {
    response.sendRedirect("managerOverview.jsp?error=invalid_id");
    return;
}

int id = Integer.parseInt(idStr);


        String status;
        if ("approve".equalsIgnoreCase(action)) {
            status = "APPROVED";
        } else if ("reject".equalsIgnoreCase(action)) {
            status = "REJECTED";
        } else {
            response.sendRedirect("managerOverview.jsp?error=invalid_action");
            return;
        }

        surrenderDAO dao = new surrenderDAO();
        try {
            dao.updateStatus(id, status);
        } catch (Exception ex) {
            Logger.getLogger(managerSurrenderingApproveRejectServlet.class.getName()).log(Level.SEVERE, null, ex);
        }

        // ✅ Redirect back to page (IMPORTANT)
        response.sendRedirect("managerOverview.jsp");
    }
}*/

//@WebServlet("/managerSurrenderingApproveRejectServlet")
public class managerSurrenderingApproveRejectServlet extends HttpServlet {

    /*@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String action = request.getParameter("action");

        if (idStr == null || action == null) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idStr);
        } catch (NumberFormatException ignored) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        String status = action.equals("approve") ? "APPROVED" : "REJECTED";

        try {
            surrenderDAO dao = new surrenderDAO();
            dao.updateStatus(id, status);
            response.setStatus(HttpServletResponse.SC_OK); // ✅ IMPORTANT
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }*/
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("Servlet Reached! ID: " + request.getParameter("id"));
        
        // Set response type to plain text
        response.setContentType("text/plain");
        PrintWriter out = response.getWriter();
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String action = request.getParameter("action").toUpperCase(); 

            surrenderDAO dao = new surrenderDAO();
            dao.updateStatus(id, action);

            // Send simple text back
            out.print("success");
        } catch (Exception e) {
            e.printStackTrace();
            out.print("error");
        }
        out.flush();
    }
}
