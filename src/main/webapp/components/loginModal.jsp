<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="${pageContext.request.contextPath}/stylesheets/modal.css" rel="stylesheet">

<div class="modal fade" id="loginModal" tabindex="-1" aria-labelledby="loginModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-body p-0">
                <div class="row g-0">
                    <!-- Left side with background image -->
                    <div class="col-md-6 bg-image">
                        <div class="welcome-text p-4 d-flex flex-column justify-content-end h-100">
                            <h2 class="text-white">Welcome back</h2>
                        </div>
                    </div>

                    <!-- Right side with login form -->
                    <div class="col-md-6">
                        <div class="login-form p-4">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h3 class="modal-title" id="loginModalLabel">Login to continue</h3>
                                <button type="button" class="btn-close" data-bs-dismiss="modal"
                                        aria-label="Close"></button>
                            </div>

                            <form id="login-form" action="${pageContext.request.contextPath}/api/login" method="post">
                                <div class="mb-3">
                                    <div class="input-group">
                                        <span class="input-group-text bg-transparent border-end-0">
                                          <i class="bi bi-person"></i>
                                        </span>
                                        <input type="text" class="form-control border-start-0" name="userNameOrEmail" id="username"
                                               placeholder="Username or E-mail" required>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <div class="input-group">
                                        <span class="input-group-text bg-transparent border-end-0">
                                          <i class="bi bi-key"></i>
                                        </span>
                                        <input type="password" class="form-control border-start-0" id="passwordInput" name="password"
                                               placeholder="Password" required>
                                        <button class="btn btn-outline-secondary border-start-0" type="button"
                                                onclick="togglePasswordVisibility()">
                                            <i class="bi bi-eye-slash"></i>
                                        </button>
                                    </div>
                                </div>
                                
                                <div id="login-error" class="alert alert-danger d-none" role="alert"></div>

                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                                <div class="mb-4">
                                    <a href="#" class="text-decoration-none text-secondary">Forgot credentials?</a>
                                </div>

                                <div class="d-grid gap-2 mb-4">
                                    <button type="submit" class="btn btn-primary">Login</button>
                                </div>

                                <hr>

                                <div class="mt-4 text-center">
                                    <p class="mb-3">Don't have an account?</p>
                                    <a href="#" class="btn btn-light w-100" onclick="showRegister()">Register</a>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Initialize modal with event handlers
    document.addEventListener('DOMContentLoaded', function() {
        const loginModal = document.getElementById('loginModal');
        
        // Clear error messages and form when modal is hidden
        loginModal.addEventListener('hidden.bs.modal', function () {
            const errorDiv = document.getElementById('login-error');
            errorDiv.classList.add('d-none');
            errorDiv.classList.remove('alert-warning');
            errorDiv.classList.add('alert-danger');
            document.getElementById('login-form').reset();
            // Clean up URL if it has error parameters
            if (window.history && window.history.replaceState) {
                const cleanURL = window.location.href.split('?')[0];
                window.history.replaceState({}, document.title, cleanURL);
            }
        });
    });

    function showLoginModal(title, message) {
        const modal = new bootstrap.Modal(document.getElementById('loginModal'));
        const errorDiv = document.getElementById('login-error');
        
        if (title && message) {
            errorDiv.textContent = message;
            errorDiv.classList.remove('d-none');
            errorDiv.classList.remove('alert-danger');
            errorDiv.classList.add('alert-warning');
            
            // Store the current URL to redirect back after login
            if (window.location.pathname !== '${pageContext.request.contextPath}/index' && 
                window.location.pathname !== '${pageContext.request.contextPath}/') {
                sessionStorage.setItem('redirectAfterLogin', window.location.href);
            }
        } else {
            errorDiv.classList.add('d-none');
        }
        
        modal.show();
    }

    function showRegister() {
        const loginModal = bootstrap.Modal.getInstance(document.getElementById('loginModal'));
        if (loginModal) {
            loginModal.hide();
        }
        
        const registerModal = new bootstrap.Modal(document.getElementById('registerModal'));
        registerModal.show();
    }

    function togglePasswordVisibility() {
        const passwordInput = document.getElementById('passwordInput');
        const toggleType = passwordInput.type === 'password' ? 'text' : 'password';
        passwordInput.type = toggleType;

        const eyeIcon = document.querySelector('#passwordInput + button i');
        eyeIcon.classList.toggle('bi-eye');
        eyeIcon.classList.toggle('bi-eye-slash');
    }
    
    // Form submission with AJAX
    document.getElementById('login-form').addEventListener('submit', function(event) {
        event.preventDefault(); // Prevent traditional form submission
        
        const username = document.getElementById('username').value;
        const password = document.getElementById('passwordInput').value;
        const errorDiv = document.getElementById('login-error');
        
        if (!username || !password) {
            errorDiv.textContent = 'Please enter both username and password';
            errorDiv.classList.remove('d-none');
            return;
        }

        // Hide any previous error messages
        errorDiv.classList.add('d-none');
        
        // Create URL-encoded data
        const formData = new URLSearchParams();
        formData.append('userNameOrEmail', username);
        formData.append('password', password);

        // Send AJAX request
        fetch('${pageContext.request.contextPath}/api/login', {
            method: 'POST',
            body: formData,
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Requested-With': 'XMLHttpRequest'
            }
        })
        .then(response => {
            console.log('Response status:', response.status);
            return response.text().then(text => {
                console.log('Raw response:', text);
                try {
                    return JSON.parse(text);
                } catch (e) {
                    console.error('JSON parse error:', e);
                    throw new Error('Invalid JSON response');
                }
            });
        })
        .then(data => {
            console.log('Parsed data:', data);
            if (data.success) {
                // Store user data in session storage
                sessionStorage.setItem('authenticated', 'true');
                sessionStorage.setItem('username', data.username);
                sessionStorage.setItem('userType', data.userType);
                
                // Update UI
                if (typeof updateAuthUI === 'function') {
                    updateAuthUI();
                }
                
                // Close the modal
                const loginModal = bootstrap.Modal.getInstance(document.getElementById('loginModal'));
                loginModal.hide();
                
                // Show success alert if the function exists
                if (typeof showSuccessAlert === 'function') {
                    showSuccessAlert('Login Successful', 'Welcome back! You have successfully logged in.');
                }
                
                // Check if we have a stored redirect URL
                const redirectUrl = sessionStorage.getItem('redirectAfterLogin');
                
                // Redirect based on priority: data.redirect > stored redirect > current page
                if (data.redirect) {
                    window.location.href = data.redirect + '?loginSuccess=true';
                } else if (redirectUrl) {
                    sessionStorage.removeItem('redirectAfterLogin'); // Clear the stored URL
                    window.location.href = redirectUrl + (redirectUrl.includes('?') ? '&' : '?') + 'loginSuccess=true';
                } else {
                    // Refresh the page if no redirect specified
                    window.location.href = window.location.pathname + '?loginSuccess=true';
                }
            } else {
                // Show error message
                errorDiv.textContent = data.message || 'Invalid username or password';
                errorDiv.classList.remove('d-none');
            }
        })
        .catch(error => {
            console.error('Login error:', error);
            errorDiv.textContent = 'An error occurred during login. Please try again.';
            errorDiv.classList.remove('d-none');
        });
    });
</script>