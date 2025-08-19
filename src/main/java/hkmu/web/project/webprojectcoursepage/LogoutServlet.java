package hkmu.web.project.webprojectcoursepage;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.json.JSONObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.io.PrintWriter;

public class LogoutServlet extends HttpServlet {
    
    private static final Logger logger = LoggerFactory.getLogger(LogoutServlet.class);
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get the session
        HttpSession session = request.getSession(false);
        
        if (session != null) {
            // Log the logout
            String username = (String) session.getAttribute("username");
            logger.info("User logged out: {}", username != null ? username : "unknown");
            
            // Invalidate the session
            session.invalidate();
        }
        
        // Redirect to the home page
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Set content type and headers
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        // Enable CORS
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "POST, GET, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        
        // Get the session
        HttpSession session = request.getSession(false);
        JSONObject jsonResponse = new JSONObject();
        
        if (session != null) {
            // Log the logout
            String username = (String) session.getAttribute("username");
            logger.info("User logged out: {}", username != null ? username : "unknown");
            
            // Invalidate the session
            session.invalidate();
            
            jsonResponse.put("success", true);
            jsonResponse.put("message", "Logout successful");
        } else {
            jsonResponse.put("success", true);
            jsonResponse.put("message", "No active session");
        }
        
        // Send the response
        PrintWriter out = response.getWriter();
        out.print(jsonResponse);
        out.flush();
    }
    
    @Override
    protected void doOptions(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        // Set CORS headers for preflight requests
        resp.setHeader("Access-Control-Allow-Origin", "*");
        resp.setHeader("Access-Control-Allow-Methods", "POST, GET, OPTIONS");
        resp.setHeader("Access-Control-Allow-Headers", "Content-Type");
        resp.setHeader("Access-Control-Max-Age", "86400");
        resp.setStatus(HttpServletResponse.SC_OK);
    }
}
