package hkmu.web.project.webprojectcoursepage;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.ServletComponentScan;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.boot.builder.SpringApplicationBuilder;

@SpringBootApplication
@ServletComponentScan  // Enable scanning for @WebServlet, @WebFilter, and @WebListener
public class WebProjectCoursePageApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(WebProjectCoursePageApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(WebProjectCoursePageApplication.class, args);
    }
}
