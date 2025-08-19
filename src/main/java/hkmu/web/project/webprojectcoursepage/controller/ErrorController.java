package hkmu.web.project.webprojectcoursepage.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class ErrorController implements org.springframework.boot.web.servlet.error.ErrorController {

    @RequestMapping("/error")
    public String handleError(HttpServletRequest request) {
        Object status = request.getAttribute(RequestDispatcher.ERROR_STATUS_CODE);

        if (status != null) {
            int statusCode = Integer.parseInt(status.toString());

            if (statusCode == HttpStatus.NOT_FOUND.value()) {
                return "forward:/WEB-INF/jsp/error404.jsp";
            }

            if (statusCode == HttpStatus.FORBIDDEN.value()) {
                return "forward:/WEB-INF/jsp/error403.jsp";
            }

            if (statusCode == HttpStatus.INTERNAL_SERVER_ERROR.value()) {
                return "forward:/WEB-INF/jsp/error500.jsp";
            }
        }
        return "forward:/WEB-INF/jsp/error.jsp";
    }
}
