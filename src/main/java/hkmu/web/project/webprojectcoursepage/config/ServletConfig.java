package hkmu.web.project.webprojectcoursepage.config;

import hkmu.web.project.webprojectcoursepage.LogoutServlet;
import hkmu.web.project.webprojectcoursepage.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.web.servlet.ServletRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
public class ServletConfig {

    @Autowired
    private UserService userService;

    @Autowired
    private PasswordEncoder passwordEncoder;

//    @Bean
//    public RegisterServlet registerServlet() {
//        RegisterServlet servlet = new RegisterServlet();
//        // Explicitly inject dependencies
//        servlet.setDependencies(userService, passwordEncoder);
//        return servlet;
//    }
//
//    @Bean
//    public ServletRegistrationBean<RegisterServlet> registerServletRegistration(RegisterServlet registerServlet) {
//        ServletRegistrationBean<RegisterServlet> servletRegistrationBean =
//            new ServletRegistrationBean<>(registerServlet, "/register");
//        servletRegistrationBean.setLoadOnStartup(1);
//        return servletRegistrationBean;
//    }

//    @Bean
//    public LoginServlet loginServlet() {
//        LoginServlet servlet = new LoginServlet();
//        // Explicitly inject dependencies
//        servlet.setDependencies(userService, passwordEncoder);
//        return servlet;
//    }
//
//    @Bean
//    public ServletRegistrationBean<LoginServlet> loginServletRegistration(LoginServlet loginServlet) {
//        ServletRegistrationBean<LoginServlet> servletRegistrationBean =
//            new ServletRegistrationBean<>(loginServlet, "/login");
//        servletRegistrationBean.setLoadOnStartup(1);
//        return servletRegistrationBean;
//    }

    @Bean
    public LogoutServlet logoutServlet() {
        return new LogoutServlet();
    }

    @Bean
    public ServletRegistrationBean<LogoutServlet> logoutServletRegistration(LogoutServlet logoutServlet) {
        ServletRegistrationBean<LogoutServlet> servletRegistrationBean =
            new ServletRegistrationBean<>(logoutServlet, "/logout");
        servletRegistrationBean.setLoadOnStartup(1);
        return servletRegistrationBean;
    }
}
