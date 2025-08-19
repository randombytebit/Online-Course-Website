/**
 * Authentication utilities for the application
 */

// Login function
async function login(username, password) {
    const formData = new FormData();
    formData.append('username', username);
    formData.append('password', password);

    try {
        const response = await fetch('${pageContext.request.contextPath}/login', {
            method: 'POST',
            body: formData,
            headers: {
                'X-Requested-With': 'XMLHttpRequest'
            }
        });
        
        const data = await response.json();
        
        if (data.success) {
            // Store user data
            sessionStorage.setItem('authenticated', 'true');
            sessionStorage.setItem('username', data.username);
            sessionStorage.setItem('userType', data.userType);
            
            // Update UI
            updateAuthUI();
        }
        
        return data;
    } catch (error) {
        console.error('Login error:', error);
        throw error;
    }
}

// Check if user is logged in
function isLoggedIn() {
    return sessionStorage.getItem('authenticated') === 'true';
}

// Get current user's username
function getCurrentUsername() {
    return sessionStorage.getItem('username');
}

// Get current user's type (student, teacher, etc.)
function getUserType() {
    return sessionStorage.getItem('userType');
}

// Logout function
function logout() {
    // Clear session storage
    sessionStorage.removeItem('authenticated');
    sessionStorage.removeItem('username');
    sessionStorage.removeItem('userType');
    
    // Send logout request to server
    fetch('${pageContext.request.contextPath}/logout', {
        method: 'POST'
    })
    .then(() => {
        // Redirect to home page
        window.location.href = '${pageContext.request.contextPath}/';
    })
    .catch(error => {
        console.error('Error during logout:', error);
        // Still redirect to home page even if there's an error
        window.location.href = '${pageContext.request.contextPath}/';
    });
}

// Update UI based on authentication status
function updateAuthUI() {
    const loggedIn = isLoggedIn();
    const username = getCurrentUsername();
    const userType = getUserType();
    
    // Elements to update (these IDs should match your actual HTML elements)
    const loginButton = document.getElementById('login-button');
    const registerButton = document.getElementById('register-button');
    const userDropdown = document.getElementById('user-dropdown');
    const usernameDisplay = document.getElementById('username-display');
    
    if (loggedIn && username) {
        // User is logged in
        if (loginButton) loginButton.classList.add('d-none');
        if (registerButton) registerButton.classList.add('d-none');
        if (userDropdown) userDropdown.classList.remove('d-none');
        if (usernameDisplay) usernameDisplay.textContent = username;
        
        // You can also update UI based on user type
        if (userType === 'student') {
            // Show student-specific UI elements
            document.querySelectorAll('.teacher-only').forEach(el => el.classList.add('d-none'));
            document.querySelectorAll('.student-only').forEach(el => el.classList.remove('d-none'));
        } else if (userType === 'teacher') {
            // Show teacher-specific UI elements
            document.querySelectorAll('.student-only').forEach(el => el.classList.add('d-none'));
            document.querySelectorAll('.teacher-only').forEach(el => el.classList.remove('d-none'));
        }
    } else {
        // User is not logged in
        if (loginButton) loginButton.classList.remove('d-none');
        if (registerButton) registerButton.classList.remove('d-none');
        if (userDropdown) userDropdown.classList.add('d-none');
        
        // Hide role-specific elements
        document.querySelectorAll('.teacher-only, .student-only').forEach(el => el.classList.add('d-none'));
    }
}

// Call this function when the page loads
document.addEventListener('DOMContentLoaded', updateAuthUI);
