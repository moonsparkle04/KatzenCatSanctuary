

import dao.treatmentPlanDAO;
import model.treatmentPlan;
import model.cat;

import java.io.IOException;
import java.util.List;
import util.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//@WebServlet(urlPatterns = {"/treatmentPlanServlet",})
@MultipartConfig(fileSizeThreshold=1024*1024*2, // 2MB
                 maxFileSize=1024*1024*10,      // 10MB
                 maxRequestSize=1024*1024*50)   // 50MB
public class treatmentPlanServlet extends HttpServlet {

    private treatmentPlanDAO dao;

    @Override
    public void init() throws ServletException {
        dao = new treatmentPlanDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String action = request.getParameter("action");

            // DELETE
            if ("delete".equals(action)) {

                int treatmentId =
                        Integer.parseInt(
                                request.getParameter("id"));

                dao.deleteTreatmentPlan(treatmentId);

                response.sendRedirect(request.getContextPath() +"/treatmentPlanServlet");
                return;
            }

            String searchQuery =
                    request.getParameter("searchQuery");

            List<treatmentPlan> plans =
                    dao.getAllTreatmentPlans(searchQuery);

            List<cat> treatmentCats =
                    dao.getEligibleAndInTreatmentCats();

            List<cat> allCats =
                    dao.getAllCats();

            request.setAttribute(
                    "treatmentPlans",
                    plans);

            request.setAttribute(
                    "inTreatmentCats",
                    treatmentCats);

            request.setAttribute(
                    "allCats",
                    allCats);

            request.getRequestDispatcher(
                    "treatmentPlan.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {

            String action =
                    request.getParameter("action");

            String idParam = request.getParameter("id");
        String catIdParam = request.getParameter("catId");

        // Safe integer parsing for planId
        int planId = 0;
        if (idParam != null && !idParam.trim().isEmpty()) {
            planId = Integer.parseInt(idParam.trim());
        }

        // Safe integer parsing for catId
        int catId = 0;
        if (catIdParam != null && !catIdParam.trim().isEmpty()) {
            catId = Integer.parseInt(catIdParam.trim());
        }

            String condition =
                    request.getParameter("condition");

            String treatmentType =
                    request.getParameter("treatmentType");

            String startDate =
                    request.getParameter("startDate");

            String endDate =
                    request.getParameter("endDate");

            String status =
                    request.getParameter("status");

            String notes =
                    request.getParameter("notes");
            
            

            if ("update".equals(action)) {

                

                dao.updateTreatmentPlan(
                        planId,
                        condition,
                        treatmentType,
                        startDate,
                        endDate,
                        status,
                        notes
              
                );

            } else {

                dao.addTreatmentPlan(
                        
                        condition,
                        treatmentType,
                        startDate,
                        endDate,
                        status,
                        notes,
                        catId
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() +"/treatmentPlanServlet");
    }
}