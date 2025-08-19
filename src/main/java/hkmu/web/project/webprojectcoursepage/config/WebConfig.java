package hkmu.web.project.webprojectcoursepage.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.ViewResolver;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;
import org.springframework.web.servlet.view.JstlView;

@Configuration
@EnableWebMvc
public class WebConfig implements WebMvcConfigurer {

    @Bean
    public ViewResolver viewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setViewClass(JstlView.class);
        resolver.setPrefix("/");
        resolver.setSuffix(".jsp");
        return resolver;
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // Static resources
        registry.addResourceHandler("/images/**").addResourceLocations("/images/");
        registry.addResourceHandler("/stylesheets/**").addResourceLocations("/stylesheets/");
        registry.addResourceHandler("/res/**").addResourceLocations("/res/");
        registry.addResourceHandler("/components/**").addResourceLocations("/components/");
        
        // More specific static resources
        registry.addResourceHandler("/*.html").addResourceLocations("/");
        registry.addResourceHandler("/*.css").addResourceLocations("/");
        registry.addResourceHandler("/*.js").addResourceLocations("/");
        registry.addResourceHandler("/*.jsp").addResourceLocations("/");
        
        // Don't use the catch-all "/**" pattern as it can interfere with servlet mappings
        // registry.addResourceHandler("/**").addResourceLocations("/");
    }
}
