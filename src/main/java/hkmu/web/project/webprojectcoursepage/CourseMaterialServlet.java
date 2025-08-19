package hkmu.web.project.webprojectcoursepage;

import hkmu.web.project.webprojectcoursepage.model.CourseMaterial;
import hkmu.web.project.webprojectcoursepage.service.CourseMaterialService;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;

import java.io.IOException;
import java.util.List;

@WebServlet("/courseMaterial")
public class CourseMaterialServlet extends HttpServlet {

    @Autowired
    private CourseMaterialService courseMaterialService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String type = request.getParameter("type");

        List<CourseMaterial> materials;
        if (type == null || type.trim().isEmpty() || "all".equalsIgnoreCase(type)) {
            // 如果 type 為空或是 'all'，返回所有資料
            materials = courseMaterialService.findAllCourseMaterials();
        } else {
            // 根據分類篩選資料
            materials = courseMaterialService.findCourseMaterialsByType(type);
        }

        // 將分類後的資料作為屬性傳遞給 JSP
        request.setAttribute("materials", materials);
        request.setAttribute("type", type); // 可選：傳遞當前分類

        // 跳轉至 JSP
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/courseMaterial.jsp");
        dispatcher.forward(request, response);
    }
}
