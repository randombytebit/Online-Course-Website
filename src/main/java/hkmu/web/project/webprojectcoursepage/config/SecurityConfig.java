package hkmu.web.project.webprojectcoursepage.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
            .csrf(csrf -> csrf.disable())  // Disable CSRF protection for now
            .authorizeHttpRequests(authorize -> authorize
                // First, allow access to static resources and basic pages for everyone
                .requestMatchers("/images/**", "/stylesheets/**", "/res/**", "/components/**").permitAll()
                .requestMatchers("/", "/index", "/index.jsp", "/api/login", "/register").permitAll()
                .requestMatchers("/error", "/error403").permitAll()
                .requestMatchers("/select-lecture", "/course-materials/select-lecture").permitAll()
                
                // Then, secure specific endpoints with role-based access
                .requestMatchers("/pollActivity/**").hasAnyAuthority("teacher", "admin")
                .requestMatchers("/pollActivity").hasAnyAuthority("teacher", "admin")
                .requestMatchers("/pollHistory").hasAnyAuthority("teacher", "student")
                .requestMatchers("/comments/history/all").hasAnyAuthority("teacher", "admin")
                .requestMatchers("/comments/history").hasAnyAuthority("teacher", "admin", "student")
                .requestMatchers("/comments/history/user/**").hasAnyAuthority("teacher", "admin")
                .requestMatchers("/comments/delete/**").hasAnyAuthority("teacher", "admin")
                .requestMatchers("/profile").hasAnyAuthority("teacher", "admin", "student")
                .requestMatchers("/poll/vote").authenticated()
                .requestMatchers("/poll/comment").authenticated()
                .requestMatchers("/poll/**").hasAnyAuthority("teacher", "student")
                .requestMatchers("/course-materials/**").hasAnyAuthority("teacher", "student")
                .requestMatchers("/materials/**").hasAnyAuthority("teacher", "student")
                    .requestMatchers("/user/**").hasAuthority("teacher")
                
                // Require authentication for logout
                .requestMatchers("/api/logout").authenticated()
                
                // Finally, allow access to everything else (this is a fallback)
                .anyRequest().permitAll()
            )
            .exceptionHandling(handling -> handling
                .accessDeniedPage("/error403")  // Redirect to 403 error page when access is denied
            )
            .logout(logout -> logout
                .logoutUrl("/api/logout")  // URL to trigger logout
                .logoutSuccessUrl("/")     // Redirect to home page after logout
                .invalidateHttpSession(true)  // Invalidate session
                .deleteCookies("JSESSIONID")  // Delete session cookie
            )
            // Add this to debug authentication issues
            .httpBasic(basic -> {});
        
        // Add our custom authentication filter before the standard authentication filter
        http.addFilterBefore(new AuthenticationFilter(), UsernamePasswordAuthenticationFilter.class);
        
        return http.build();
    }
    
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}
