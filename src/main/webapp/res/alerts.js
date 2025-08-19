
function showAlert(type, title, message, timeout = 5000) {
    // Get or create the alert container
    let alertContainer = document.getElementById('alertContainer');
    
    // If the container doesn't exist, create it
    if (!alertContainer) {
        alertContainer = document.createElement('div');
        alertContainer.id = 'alertContainer';
        alertContainer.className = 'position-fixed';
        alertContainer.style.bottom = '20px';
        alertContainer.style.right = '20px';
        alertContainer.style.zIndex = '1050';
        document.body.appendChild(alertContainer);
    }
    
    // Create the alert element
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type} alert-dismissible fade show`;
    alertDiv.role = 'alert';
    
    // Set the content
    alertDiv.innerHTML = `
        ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    `;
    
    // Add the alert to the container
    alertContainer.appendChild(alertDiv);
    
    // Show the container
    alertContainer.style.display = 'block';
    
    // Create a Bootstrap Alert instance
    const bsAlert = new bootstrap.Alert(alertDiv);
    
    // Auto-dismiss after timeout (if timeout > 0)
    if (timeout > 0) {
        setTimeout(() => {
            bsAlert.close();
            // If this was the last alert, hide the container
            setTimeout(() => {
                if (alertContainer.children.length === 0) {
                    alertContainer.style.display = 'none';
                }
            }, 150); // Small delay to allow for fade animation
        }, timeout);
    }
    
    // When the alert is closed, check if we need to hide the container
    alertDiv.addEventListener('closed.bs.alert', () => {
        if (alertContainer.children.length === 0) {
            alertContainer.style.display = 'none';
        }
    });
}

function showSuccessAlert(title, message, timeout = 5000) {
    showAlert('success', title, message, timeout);
}

function showWarningAlert(title, message, timeout = 5000) {
    showAlert('warning', title, message, timeout);
}

function showErrorAlert(title, message, timeout = 5000) {
    showAlert('danger', title, message, timeout);
}

function showInfoAlert(title, message, timeout = 5000) {
    showAlert('info', title, message, timeout);
}

// Check for URL parameters on page load to show appropriate alerts
document.addEventListener('DOMContentLoaded', function() {
    const urlParams = new URLSearchParams(window.location.search);
    
    if (urlParams.has('loginSuccess')) {
        showSuccessAlert('Login Successful', 'You have successfully logged in.');
    } else if (urlParams.has('logoutSuccess')) {
        showInfoAlert('Logout Successful', 'You have been successfully logged out.');
    } else if (urlParams.has('registerLoginSuccess')) {
        showSuccessAlert('Registration Successful', 'Register successful, you are now logged in');
    } else if (urlParams.has('registerSuccess')) {
        showSuccessAlert('Registration Successful', 'Register successful, you are now logged in');
    } else if (urlParams.has('error')) {
        const errorMessage = urlParams.get('error');
        showErrorAlert('Error', errorMessage || 'An error occurred.');
    }
    
    // Clean URL parameters after processing
    if (window.history && window.history.replaceState && 
        (urlParams.has('loginSuccess') || urlParams.has('logoutSuccess') || 
         urlParams.has('registerSuccess') || urlParams.has('error'))) {
        const cleanURL = window.location.href.split('?')[0];
        window.history.replaceState({}, document.title, cleanURL);
    }
});
