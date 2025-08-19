package hkmu.web.project.webprojectcoursepage.config;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.Collections;

/**
 * Filter to ensure that session-based authentication is properly synchronized with Spring Security's context.
 * This is needed because we're using a custom authentication mechanism (session-based) instead of Spring Security's default.
 */
public class AuthenticationFilter extends OncePerRequestFilter {

    private static final Logger logger = LoggerFactory.getLogger(AuthenticationFilter.class);

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)
            throws ServletException, IOException {
        
        // Check if there's already an authentication in the security context
        if (SecurityContextHolder.getContext().getAuthentication() == null || 
            !SecurityContextHolder.getContext().getAuthentication().isAuthenticated()) {
            
            // Get the session
            HttpSession session = request.getSession(false);
            
            // If session exists and user is authenticated in the session
            if (session != null && Boolean.TRUE.equals(session.getAttribute("authenticated"))) {
                String username = (String) session.getAttribute("username");
                String userType = (String) session.getAttribute("userType");
                
                if (username != null && userType != null) {
                    logger.debug("Setting authentication for user: {} with role: {}", username, userType);
                    
                    // Create authentication token with the user's role as authority
                    Authentication auth = new UsernamePasswordAuthenticationToken(
                        username, 
                        null, 
                        Collections.singletonList(new SimpleGrantedAuthority(userType))
                    );
                    
                    // Set the authentication in the security context
                    SecurityContextHolder.getContext().setAuthentication(auth);
                    
                    logger.debug("Authentication set successfully for user: {}", username);
                }
            }
        }
        
        // Continue with the filter chain
        filterChain.doFilter(request, response);
    }
}
