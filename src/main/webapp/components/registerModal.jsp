<%--
  Created by IntelliJ IDEA.
  User: satanxero
  Date: 4/3/25
  Time: 14:01
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link href="stylesheets/modalRegister.css" rel="stylesheet"/>
<script src="${pageContext.request.contextPath}/res/alerts.js"></script>

<!-- Registration Modal -->
<div class="modal fade" id="registerModal" tabindex="-1" aria-labelledby="registerModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body p-0">
        <div class="row g-0">
          <!-- Left side with background image -->
          <div class="col-md-6 bg-image">
            <div class="welcome-text p-4 d-flex flex-column justify-content-end h-100">
              <h2 class="text-white">Register</h2>
            </div>
          </div>

          <!-- Right side with registration form -->
          <div class="col-md-6">
            <div class="registration-form p-4">
              <div class="d-flex justify-content-between align-items-center mb-3">
                <button type="button" class="btn btn-link text-dark p-0">
                  <i class="bi bi-arrow-left fs-4"></i>
                </button>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
              </div>

              <h4 class="mb-4">Please fill in all the fields</h4>

              <div id="register-alert-container" class="alert alert-danger d-none" role="alert" style="background-color: #f8d7da; border-color: #f5c6cb;"></div>

              <form id="registrationForm" action="${pageContext.request.contextPath}/api/login" method="post" onsubmit="return submitRegistration(event)">
                <!-- Email field -->
                <div class="mb-3">
                  <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0">
                      <i class="bi bi-envelope"></i>
                    </span>
                    <input type="email" name="email" class="form-control border-start-0" placeholder="E-mail" required>
                  </div>
                </div>

                <!-- First Name field -->
                <div class="mb-3">
                  <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0">
                      <i class="bi bi-person"></i>
                    </span>
                    <input type="text" name="firstName" class="form-control border-start-0" placeholder="First Name" required>
                  </div>
                </div>

                <!-- Last Name field -->
                <div class="mb-3">
                  <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0">
                      <i class="bi bi-person"></i>
                    </span>
                    <input type="text" name="lastName" class="form-control border-start-0" placeholder="Last Name" required>
                  </div>
                </div>

                <!-- Username field -->
                <div class="mb-3">
                  <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0">
                      <i class="bi bi-person"></i>
                    </span>
                    <input type="text" name="username" class="form-control border-start-0" placeholder="Username" required>
                  </div>
                </div>

                <div class="mb-3">
                  <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0">
                      <i class="bi bi-telephone"></i>
                    </span>
                    <input type="text" name="phonenum" class="form-control border-start-0" placeholder="Phone Number" required>
                  </div>
                </div>

                <!-- Password field -->
                <div class="mb-3">
                  <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0">
                      <i class="bi bi-key"></i>
                    </span>
                    <input type="password" name="password" id="input_password" class="form-control border-start-0" placeholder="Password" oninput="checkPassword()" required>
                    <button class="btn btn-outline-secondary border-start-0" type="button" id="togglePassword">
                      <i class="bi bi-eye-slash"></i>
                    </button>
                  </div>
                </div>

                <!-- Password requirements -->
                <div class="mb-3 text-muted small">
                  <p class="mb-1">Password Requirements:</p>
                  <p class="mb-1" id="p_register_req1_8char">At least 8 characters</p>
                  <p class="mb-1" id="p_register_req2_case">At least 1 Uppercase letter and lowercase letter</p>
                </div>

                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                
                <style>
                  :root {
                    --error: #dc3545;
                    --success: #198754;
                  }
                </style>

                <!-- Confirm Password field -->
                <div class="mb-4">
                  <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0">
                      <i class="bi bi-key"></i>
                    </span>
                    <input type="password" name="confirmPassword" id="input_confirm_password" class="form-control border-start-0" placeholder="Confirm Password" oninput="checkPassword()" required>
                    <button class="btn btn-outline-secondary border-start-0" type="button" id="toggleConfirmPassword">
                      <i class="bi bi-eye-slash"></i>
                    </button>
                  </div>
                </div>

                <!-- Checkboxes -->
                <div class="mb-3">
                  <div class="form-check">
                    <input class="form-check-input" type="checkbox" id="promotionCheckbox" checked>
                    <label class="form-check-label" for="promotionCheckbox">
                      I would like to receive promotion by email
                    </label>
                  </div>
                </div>

                <div class="mb-4">
                  <div class="form-check">
                    <input class="form-check-input" type="checkbox" id="termsCheckbox" required>
                    <label class="form-check-label" for="termsCheckbox">
                      I accept the <a href="#" class="text-primary">Privacy Policy</a> and <a href="#" class="text-primary">Terms of use</a>
                    </label>
                  </div>
                </div>

                <!-- Register button -->
                <div class="d-grid gap-2">
                  <button type="submit" class="btn btn-primary">Register</button>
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

  function showRegisterModal(){
    var modal = new bootstrap.Modal(document.getElementById('registerModal'));
    modal.show();
  }

  document.addEventListener('DOMContentLoaded', function() {
    // Reset form and alerts when modal is hidden
    const registerModal = document.getElementById('registerModal');
    registerModal.addEventListener('hidden.bs.modal', function () {
        const alertDiv = document.getElementById('register-alert-container');
        alertDiv.classList.add('d-none');
        alertDiv.classList.remove('alert-success', 'alert-danger');
        document.getElementById('registrationForm').reset();
        
        // Reset password requirement colors
        document.getElementById('p_register_req1_8char').style.color = '';
        document.getElementById('p_register_req2_case').style.color = '';
        document.getElementById('input_confirm_password').style.borderColor = '';
    });
    
    const togglePassword = document.getElementById('togglePassword');
    const toggleConfirmPassword = document.getElementById('toggleConfirmPassword');
    const passwordInput = togglePassword.parentElement.querySelector('input[type="password"]');
    const confirmPasswordInput = toggleConfirmPassword.parentElement.querySelector('input[type="password"]');

    togglePassword.addEventListener('click', function() {
      const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
      passwordInput.setAttribute('type', type);

      // Toggle eye icon
      const iconElement = this.querySelector('i');
      iconElement.classList.toggle('bi-eye');
      iconElement.classList.toggle('bi-eye-slash');
    });

    toggleConfirmPassword.addEventListener('click', function() {
      const type = confirmPasswordInput.getAttribute('type') === 'password' ? 'text' : 'password';
      confirmPasswordInput.setAttribute('type', type);

      // Toggle eye icon
      const iconElement = this.querySelector('i');
      iconElement.classList.toggle('bi-eye');
      iconElement.classList.toggle('bi-eye-slash');
    });

  });

  function submitRegistration(event) {
    event.preventDefault();
    
    // First check password requirements
    if (!checkPassword()) {
        showModalAlert("Password not met requirements, or not match");
        return false;
    }

    // Get form data
    const form = document.getElementById('registrationForm');
    const formData = new FormData(form);
    
    // Convert FormData to URL encoded string
    const urlEncodedData = new URLSearchParams();
    for (const pair of formData) {
        urlEncodedData.append(pair[0], pair[1]);
    }
    
    console.log("Submitting registration with data:", Object.fromEntries(urlEncodedData));

    // Submit form using fetch with proper content type
    fetch('/api/register', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: urlEncodedData
    })
    .then(response => {
        console.log("Response status:", response.status);
        // Check if the response is valid JSON
        const contentType = response.headers.get('content-type');
        if (contentType && contentType.includes('application/json')) {
            return response.json();
        } else {
            // If not JSON, get the text and throw an error
            return response.text().then(text => {
                throw new Error('Expected JSON response but got: ' + text);
            });
        }
    })
    .then(data => {
        console.log("Response data:", data);
        if (data.success) {
            // Close the modal first
            var modal = bootstrap.Modal.getInstance(document.getElementById('registerModal'));
            modal.hide();
            
            if (data.loginSuccess) {
                // Redirect with success parameter
                window.location.href = window.location.pathname + '?registerSuccess=true';
            } else {
                // If auto-login wasn't successful, redirect to login page
                window.location.href = '${pageContext.request.contextPath}/login';
            }
        } else {
          showModalAlert(data.message);
        }
    })
    .catch(error => {
        console.error("Registration error:", error);
        showModalAlert('An error occurred during registration: ' + error.message);
    });

    return false;
  }

  function showModalAlert(message, type = 'danger') {
    const alertDiv = document.getElementById('register-alert-container');
    alertDiv.className = `alert alert-${type} alert-dismissible fade show`;
    alertDiv.textContent = message;
    alertDiv.classList.remove('d-none');
    
    // Set proper styling based on alert type
    if (type === 'danger') {
        alertDiv.style.backgroundColor = '#f8d7da';
        alertDiv.style.borderColor = '#f5c6cb';
        alertDiv.style.color = '#721c24';
    } else if (type === 'success') {
        alertDiv.style.backgroundColor = '#d4edda';
        alertDiv.style.borderColor = '#c3e6cb';
        alertDiv.style.color = '#155724';
    }
  }

  function checkPassword() {
    var password = document.getElementById('input_password').value;
    var confirmPassword = document.getElementById('input_confirm_password').value;
    
    // Get the requirement elements
    var lengthReq = document.getElementById('p_register_req1_8char');
    
    // Get colors from CSS variables
    var errorColor = getComputedStyle(document.documentElement).getPropertyValue('--error');
    var successColor = getComputedStyle(document.documentElement).getPropertyValue('--success');
    
    // Check password length (at least 8 characters)
    if (password.length >= 8) {
        lengthReq.style.color = successColor;
    } else {
        lengthReq.style.color = errorColor;
    }
    
    // Check for uppercase and lowercase letters
    var hasUpperCase = /[A-Z]/.test(password);
    var hasLowerCase = /[a-z]/.test(password);
    
    // Update the case requirement text color
    var caseReq = document.getElementById('p_register_req2_case');
    if (hasUpperCase && hasLowerCase) {
        caseReq.style.color = successColor;
    } else {
        caseReq.style.color = errorColor;
    }
    
    // Check if passwords match
    if (password === confirmPassword && password !== '') {
        document.getElementById('input_confirm_password').style.borderColor = successColor;
    } else if (confirmPassword !== '') {
        document.getElementById('input_confirm_password').style.borderColor = errorColor;
    }
    
    // Return true if all conditions are met
    return password.length >= 8 && hasUpperCase && hasLowerCase && password === confirmPassword;
  }

</script>
