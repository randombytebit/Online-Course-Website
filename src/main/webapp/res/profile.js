document.addEventListener('DOMContentLoaded', function() {
    // Get all edit buttons
    const editButtons = document.querySelectorAll('.edit-button');
    
    editButtons.forEach(button => {
        button.addEventListener('click', function() {
            const inputGroup = this.closest('.input-group');
            const input = inputGroup.querySelector('input');
            const fieldName = input.getAttribute('data-field');
            
            if (input.readOnly) {
                // Enable editing
                input.readOnly = false;
                input.focus();
                button.innerHTML = '<i class="bi bi-check"></i>';
                button.classList.remove('btn-outline-secondary');
                button.classList.add('btn-success');
            } else {
                // Save changes
                const updatedData = {
                    [fieldName]: input.value
                };
                
                fetch('/profile/update', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify(updatedData)
                })
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Network response was not ok');
                    }
                    return response.json();
                })
                .then(data => {
                    // Update successful
                    input.readOnly = true;
                    button.innerHTML = '<i class="bi bi-pencil"></i>';
                    button.classList.remove('btn-success');
                    button.classList.add('btn-outline-secondary');
                    
                    // Show success message
                    showAlert('Profile updated successfully!', 'success');
                })
                .catch(error => {
                    console.error('Error:', error);
                    showAlert('Failed to update profile. Please try again.', 'danger');
                });
            }
        });
    });
});

function showAlert(message, type) {
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type} alert-dismissible fade show`;
    alertDiv.role = 'alert';
    alertDiv.innerHTML = `
        ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    `;
    
    document.querySelector('.main-content').insertBefore(alertDiv, document.querySelector('.main-content').firstChild);
    
    // Auto dismiss after 3 seconds
    setTimeout(() => {
        alertDiv.remove();
    }, 3000);
}
