/**
 * Authentication check utility
 * This file provides a common function to check if a user is authenticated
 * and show the login modal if they are not.
 */

// Function to check authentication status with the server
function checkServerAuthStatus() {
    fetch(contextPath + '/api/auth-test')
        .then(response => response.json())
        .then(data => {
            console.log('Server authentication status:', data);
            
            // Update session storage based on server response
            if (data.sessionAuthenticated === true) {
                sessionStorage.setItem('authenticated', 'true');
                if (data.sessionUserType) {
                    sessionStorage.setItem('userType', data.sessionUserType);
                }
                if (data.sessionUsername) {
                    sessionStorage.setItem('username', data.sessionUsername);
                }
                console.log('Updated session storage from server authentication data');
            } else {
                // Clear session storage if not authenticated on server
                sessionStorage.removeItem('authenticated');
                sessionStorage.removeItem('userType');
                sessionStorage.removeItem('username');
                console.log('Cleared session storage as server reports not authenticated');
            }
        })
        .catch(error => {
            console.error('Error checking authentication status:', error);
        });
}

function checkIsAuthenticated() {
    const isAuthenticated = sessionStorage.getItem('authenticated') === 'true';

    if (isAuthenticated) {
        return true;
    }

    const serverAuthenticated = document.body.getAttribute('data-authenticated') === 'true';
    
    if (serverAuthenticated) {
        sessionStorage.setItem('authenticated', 'true');

        if (document.body.hasAttribute('data-user-type')) {
            sessionStorage.setItem('userType', document.body.getAttribute('data-user-type'));
        }

        if (document.body.hasAttribute('data-username')) {
            sessionStorage.setItem('username', document.body.getAttribute('data-username'));
        }
        
        return true;
    }

    if (window.location.pathname !== contextPath + '/index' && 
        window.location.pathname !== contextPath + '/') {
        sessionStorage.setItem('redirectAfterLogin', window.location.href);
    }

    const loginModal = document.getElementById('loginModal');
    
    if (loginModal && typeof showLoginModal === 'function') {
        showLoginModal('Authentication Required', 'Log in to continue');
    } else {
        window.location.href = contextPath + '/index?showLogin=true';
    }
    
    return false;
}

let contextPath = '';
document.addEventListener('DOMContentLoaded', function() {
    // Try to get the context path from a meta tag
    const metaContextPath = document.querySelector('meta[name="contextPath"]');
    if (metaContextPath) {
        contextPath = metaContextPath.getAttribute('content');
    }
    
    // Check server authentication status when page loads
    setTimeout(function() {
        checkServerAuthStatus();
    }, 500); // Small delay to ensure everything is loaded
});
