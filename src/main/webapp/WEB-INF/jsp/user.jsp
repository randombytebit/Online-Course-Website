<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    pageContext.setAttribute("formatter", DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
%>

<title>User Management</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/user-management.css">

<div class="content-container">
    <h2 style="margin-bottom: 16px">User Management</h2>

    <!-- Success and Error Messages -->
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <!-- Search and Filter -->
    <div class="card mb-4">
        <div class="card-body">
            <div class="row">
                <div class="col-md-6">
                    <div class="input-group">
                        <input type="text" id="searchInput" class="form-control" placeholder="Search users...">
                        <button class="btn btn-outline-secondary" type="button" id="searchButton">
                            <i class="bi bi-search"></i>
                        </button>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="d-flex justify-content-md-end">
                        <div class="btn-group" role="group">
                            <button type="button" class="btn btn-outline-primary filter-btn active" data-filter="all">All</button>
                            <button type="button" class="btn btn-outline-primary filter-btn" data-filter="student">Students</button>
                            <button type="button" class="btn btn-outline-primary filter-btn" data-filter="teacher">Teachers</button>
                            <button type="button" class="btn btn-outline-primary filter-btn" data-filter="admin">Admins</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- User List -->
    <div class="user-list">
        <c:forEach items="${users}" var="user" varStatus="status">
            <div class="card user-card" data-role="${user.userType}">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">${user.firstName} ${user.lastName}</h5>
                    <span class="role-badge role-${user.userType}">${user.userType}</span>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <p><strong>Username:</strong> ${user.username}</p>
                            <p><strong>Email:</strong> ${user.email}</p>
                            <p><strong>ID:</strong> <small>${user.id}</small></p>
                        </div>
                        <div class="col-md-6 text-md-end">
                            <div class="user-actions">
                                <button class="btn btn-primary btn-sm" onclick="editUser('${user.id}')" data-userid="${user.id}">
                                    <i class="bi bi-pencil"></i> Edit
                                </button>
                                <c:choose>
                                    <c:when test="${user.id eq currentUserId}">
                                        <button class="btn btn-danger btn-sm" disabled title="Cannot delete your own account">
                                            <i class="bi bi-lock"></i> Delete
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <button class="btn btn-danger btn-sm" onclick="confirmDelete('${user.id}')" data-userid="${user.id}">
                                            <i class="bi bi-trash"></i> Delete
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<!-- Edit User Modal -->
<div class="modal fade user-modal" id="editUserModal" tabindex="-1" aria-labelledby="editUserModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="editUserModalLabel">Edit User</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="editUserForm" action="${pageContext.request.contextPath}/users/update" method="post">
                    <input type="hidden" id="userId" name="id">
                    <input type="hidden" id="username" name="username">
                    
                    <div class="mb-3">
                        <label for="firstName" class="form-label">First Name</label>
                        <input type="text" class="form-control" id="firstName" name="firstName" required>
                    </div>
                    
                    <div class="mb-3">
                        <label for="lastName" class="form-label">Last Name</label>
                        <input type="text" class="form-control" id="lastName" name="lastName" required>
                    </div>
                    
                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control" id="email" name="email" required>
                    </div>
                    
                    <div class="mb-3">
                        <label for="userType" class="form-label">Role</label>
                        <select class="form-select" id="userType" name="userType" required>
                            <option value="student">Student</option>
                            <option value="teacher">Teacher</option>
                            <option value="admin">Admin</option>
                        </select>
                    </div>
                    
                    <div class="mb-3">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="changePassword">
                            <label class="form-check-label" for="changePassword">
                                Change Password
                            </label>
                        </div>
                    </div>
                    
                    <div id="passwordFields" style="display: none;">
                        <div class="mb-3 password-field">
                            <label for="newPassword" class="form-label">New Password</label>
                            <input type="password" class="form-control" id="newPassword" name="newPassword">
                            <button type="button" class="password-toggle" onclick="togglePasswordVisibility('newPassword')">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                        
                        <div class="mb-3 password-field">
                            <label for="confirmPassword" class="form-label">Confirm Password</label>
                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword">
                            <button type="button" class="password-toggle" onclick="togglePasswordVisibility('confirmPassword')">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-primary" onclick="submitUserForm()">Save Changes</button>
            </div>
        </div>
    </div>
</div>

<!-- Delete Confirmation Modal -->
<div class="modal fade user-modal" id="deleteConfirmModal" tabindex="-1" aria-labelledby="deleteConfirmModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="deleteConfirmModalLabel">Confirm Delete</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete this user? This action cannot be undone.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-danger" id="confirmDeleteBtn">Delete</button>
            </div>
        </div>
    </div>
</div>

<script>
    // User filtering
    document.addEventListener('DOMContentLoaded', function() {
        // Debug current user information
        const currentUserId = '<c:out value="${currentUserId}" default="" />';
        console.log("Current logged-in user ID from model:", currentUserId);
        console.log("Current logged-in user ID from session:", '<c:out value="${sessionScope.userId}" default="" />');
        
        // Make sure we have a valid currentUserId
        if (!currentUserId) {
            console.warn("Warning: currentUserId is empty. This may cause issues with delete functionality.");
        }
        
        // Debug all user cards
        console.log("Number of user cards:", document.querySelectorAll('.user-card').length);
        document.querySelectorAll('.user-card').forEach((card, index) => {
            console.log(`User card ${index} role:`, card.getAttribute('data-role'));
        });
        
        // Add user ID to each delete button for validation
        document.querySelectorAll('.user-card').forEach(card => {
            const deleteBtn = card.querySelector('.btn-danger');
            if (deleteBtn) {
                const onclickAttr = deleteBtn.getAttribute('onclick');
                if (onclickAttr) {
                    const matches = onclickAttr.match(/'([^']+)'/);
                    if (matches && matches.length > 1) {
                        const userId = matches[1];
                        
                        // If this is the current user, disable the delete button
                        if (userId === currentUserId) {
                            deleteBtn.disabled = true;
                            deleteBtn.title = 'Cannot delete your own account';
                            deleteBtn.innerHTML = '<i class="bi bi-lock"></i> Delete';
                        }
                    }
                }
            }
        });
        
        // Filter buttons
        const filterButtons = document.querySelectorAll('.filter-btn');
        filterButtons.forEach(button => {
            button.addEventListener('click', function() {
                // Remove active class from all buttons
                filterButtons.forEach(btn => btn.classList.remove('active'));
                // Add active class to clicked button
                this.classList.add('active');
                
                const filter = this.getAttribute('data-filter');
                filterUsers(filter);
            });
        });
        
        // Search functionality
        document.getElementById('searchButton').addEventListener('click', function() {
            const searchTerm = document.getElementById('searchInput').value.toLowerCase();
            searchUsers(searchTerm);
        });
        
        document.getElementById('searchInput').addEventListener('keyup', function(event) {
            if (event.key === 'Enter') {
                const searchTerm = this.value.toLowerCase();
                searchUsers(searchTerm);
            }
        });
        
        // Password change checkbox
        document.getElementById('changePassword').addEventListener('change', function() {
            const passwordFields = document.getElementById('passwordFields');
            passwordFields.style.display = this.checked ? 'block' : 'none';
            
            // Reset password fields when unchecked
            if (!this.checked) {
                document.getElementById('newPassword').value = '';
                document.getElementById('confirmPassword').value = '';
            }
        });
        
        // Add event listener to the confirm delete button
        document.getElementById('confirmDeleteBtn').addEventListener('click', function() {
            const userId = this.getAttribute('data-userid');
            if (userId) {
                deleteUser(userId);
            } else {
                console.error('No user ID found for deletion');
                showAlert('Error: No user ID found for deletion', 'danger');
            }
        });
    });
    
    function filterUsers(role) {
        const userCards = document.querySelectorAll('.user-card');
        userCards.forEach(card => {
            if (role === 'all' || card.getAttribute('data-role') === role) {
                card.style.display = 'block';
            } else {
                card.style.display = 'none';
            }
        });
    }
    
    function searchUsers(term) {
        const userCards = document.querySelectorAll('.user-card');
        userCards.forEach(card => {
            const cardContent = card.textContent.toLowerCase();
            if (cardContent.includes(term)) {
                card.style.display = 'block';
            } else {
                card.style.display = 'none';
            }
        });
    }
    
    function editUser(userId) {
        console.log("Edit function called with ID parameter:", userId);
        
        // 获取事件触发元素
        const button = event.currentTarget;
        // 从按钮的 data-userid 属性读取用户ID (双重保险)
        const dataUserId = button.getAttribute('data-userid');
        
        console.log("ID from button data attribute:", dataUserId);
        console.log("ID from function parameter:", userId);
        
        // 验证两个 ID 是否匹配
        if (dataUserId !== userId) {
            console.error("ID mismatch between parameter and data attribute!");
            console.error(`Parameter ID: ${userId}, Data attribute ID: ${dataUserId}`);
            // 优先使用 data 属性中的 ID
            userId = dataUserId;
        }
        
        // 添加 UUID 格式檢查
        if (!userId || userId.trim() === '') {
            showAlert('Invalid user ID: empty or null', 'danger');
            return;
        }
        
        // 使用一个新的不可变变量存储 ID，避免任何污染
        const targetUserId = userId.trim();
        
        // 完全重建请求 URL，避免任何拼接问题 - 确保 ID 被正确附加
        const contextPath = "${pageContext.request.contextPath}";
        const requestUrl = contextPath + "/users/" + targetUserId;
        console.log("Final request URL:", requestUrl);
        
        // 检查确保 URL 末尾有用户 ID
        if (!requestUrl.endsWith(targetUserId)) {
            console.error("URL构建错误 - ID未被正确附加:", requestUrl);
            showAlert('Error in building request URL', 'danger');
            return;
        }
        
        // 显示加载状态
        document.body.style.cursor = 'wait';
        button.disabled = true;
        const originalContent = button.innerHTML;
        button.innerHTML = '<i class="bi bi-hourglass-split"></i> Loading...';
        
        // 清除请求缓存，强制刷新
        fetch(requestUrl, {
            method: 'GET',
            headers: {
                'Accept': 'application/json',
                'Content-Type': 'application/json',
                'Cache-Control': 'no-cache, no-store, must-revalidate',
                'Pragma': 'no-cache',
                'Expires': '0'
            },
            credentials: 'same-origin'
        })
            .then(response => {
                // 恢复按钮状态
                document.body.style.cursor = 'default';
                button.disabled = false;
                button.innerHTML = originalContent;
                
                console.log("Response status:", response.status);
                console.log("Response headers:", 
                    Array.from(response.headers.entries())
                        .map(([key, value]) => `${key}: ${value}`)
                        .join(', ')
                );
                
                if (!response.ok) {
                    throw new Error(`HTTP error! Status: ${response.status}`);
                }
                return response.json();
            })
            .then(user => {
                console.log("Received user data:", JSON.stringify(user));
                
                // Ensure we have valid data and it matches the requested ID
                if (!user || !user.id) {
                    throw new Error('Invalid user data received');
                }
                
                // 验证返回的用户ID与请求的ID是否匹配
                if (user.id !== targetUserId) {
                    console.error(`ERROR: Expected user ID ${targetUserId}, but received ${user.id}`);
                    throw new Error(`Server returned the wrong user data (ID mismatch). Expected ${targetUserId}, got ${user.id}`);
                }
                
                console.log("Populating form with user data. ID:", user.id);
                
                // 重置表单
                document.getElementById('editUserForm').reset();
                
                // Populate the form with user data
                document.getElementById('userId').value = user.id;
                document.getElementById('username').value = user.username;
                document.getElementById('firstName').value = user.firstName;
                document.getElementById('lastName').value = user.lastName;
                document.getElementById('email').value = user.email;
                document.getElementById('userType').value = user.userType;
                
                // Reset password fields
                document.getElementById('changePassword').checked = false;
                document.getElementById('passwordFields').style.display = 'none';
                document.getElementById('newPassword').value = '';
                document.getElementById('confirmPassword').value = '';
                
                // 更新模态窗口标题，显示正在编辑的用户名
                document.getElementById('editUserModalLabel').textContent = `Edit User: ${user.firstName} ${user.lastName} (${user.username})`;
                
                // Show the modal
                const editModal = new bootstrap.Modal(document.getElementById('editUserModal'));
                editModal.show();
            })
            .catch(error => {
                // 恢复按钮状态
                document.body.style.cursor = 'default';
                button.disabled = false;
                button.innerHTML = originalContent;
                
                console.error('Error fetching user data:', error);
                showAlert('Error loading user data: ' + error.message, 'danger');
            });
    }
    
    function submitUserForm() {
        const form = document.getElementById('editUserForm');
        const changePassword = document.getElementById('changePassword').checked;
        
        // 驗證用戶 ID
        const userId = document.getElementById('userId').value;
        if (!userId || userId.trim() === '') {
            showAlert('Error: Missing user ID in form', 'danger');
            return;
        }
        
        console.log("Submitting form for user ID:", userId);
        
        // Validate password fields if change password is checked
        if (changePassword) {
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            if (!newPassword) {
                showAlert('Please enter a new password.', 'danger');
                return;
            }
            
            if (newPassword !== confirmPassword) {
                showAlert('Passwords do not match.', 'danger');
                return;
            }
        }
        
        // Submit the form
        const formData = new FormData(form);
        
        // Ensure the UUID is properly formatted
        console.log("User ID for update:", userId);
        
        // Add a flag to indicate if password should be changed
        formData.append('changePassword', changePassword);
        
        // Log form data for debugging
        console.log("Form action:", form.action);
        console.log("Form data entries:");
        for (let pair of formData.entries()) {
            console.log(pair[0] + ': ' + (pair[0] === 'newPassword' ? '******' : pair[1]));
        }
        
        fetch(form.action, {
            method: 'POST',
            body: formData
        })
        .then(response => {
            console.log("Response status:", response.status);
            console.log("Response headers:", 
                Array.from(response.headers.entries())
                    .map(([key, value]) => `${key}: ${value}`)
                    .join(', '));
                    
            if (!response.ok) {
                return response.text().then(text => {
                    console.error("Error response:", text);
                    throw new Error('Server error: ' + response.status);
                });
            }
            
            const contentType = response.headers.get('content-type');
            if (contentType && contentType.includes('application/json')) {
                return response.json();
            } else {
                return { success: true, message: 'User updated successfully!' };
            }
        })
        .then(data => {
            console.log("Success response:", data);
            // Close the modal
            const modal = bootstrap.Modal.getInstance(document.getElementById('editUserModal'));
            modal.hide();
            
            // Show success message and reload the page
            showAlert('User updated successfully!', 'success');
            setTimeout(() => {
                window.location.reload();
            }, 1500);
        })
        .catch(error => {
            console.error('Error:', error);
            showAlert('Error updating user. Please try again: ' + error.message, 'danger');
        });
    }
    
    function confirmDelete(userId) {
        console.log("Starting delete confirmation for user ID:", userId);
        
        // 获取事件触发元素
        const button = event.currentTarget;
        // 从按钮的 data-userid 属性读取用户ID (双重保险)
        const dataUserId = button.getAttribute('data-userid');
        
        console.log("ID from button data attribute:", dataUserId);
        console.log("ID from function parameter:", userId);
        
        // 验证两个 ID 是否匹配
        if (dataUserId !== userId) {
            console.error("ID mismatch between parameter and data attribute!");
            console.error(`Parameter ID: ${userId}, Data attribute ID: ${dataUserId}`);
            // 优先使用 data 属性中的 ID
            userId = dataUserId;
        }
        
        // 添加 UUID 格式檢查
        if (!userId || userId.trim() === '') {
            showAlert('Invalid user ID: empty or null', 'danger');
            return;
        }
        
        // 使用一个新的不可变变量存储 ID
        const targetUserId = userId.trim();
        
        // Check if trying to delete the current user
        const currentUserId = '<c:out value="${currentUserId}" default="" />';
        console.log("Current user ID from model:", currentUserId);
        console.log("User ID to delete:", targetUserId);
        
        if (currentUserId && targetUserId === currentUserId) {
            console.error("Cannot delete your own account");
            showAlert("Cannot delete your own account", 'danger');
            return;
        }
        
        // Set up the delete confirmation with debug info
        console.log("Setting up delete confirmation with ID:", targetUserId);
        
        // Add a text showing which user we're deleting (for confirmation)
        const modalBody = document.querySelector('#deleteConfirmModal .modal-body');
        modalBody.innerHTML = `
            <p>Are you sure you want to delete this user? This action cannot be undone.</p>
            <p class="text-danger">User ID to delete: <code>${targetUserId}</code></p>
        `;
        
        const deleteBtn = document.getElementById('confirmDeleteBtn');
        deleteBtn.setAttribute('data-userid', targetUserId);
        console.log("Set delete button data-userid attribute to:", deleteBtn.getAttribute('data-userid'));
        
        // Show the modal
        const deleteModal = new bootstrap.Modal(document.getElementById('deleteConfirmModal'));
        deleteModal.show();
    }
    
    function deleteUser(userId) {
        console.log("Starting user deletion with ID:", userId);
        
        if (!userId || userId.trim() === '') {
            console.error("Invalid user ID provided for deletion");
            showAlert("Error: Invalid user ID", 'danger');
            return;
        }
        
        // 使用一个新的不可变变量存储 ID
        const targetUserId = userId.trim();
        
        // Check if trying to delete the current user
        const currentUserId = '<c:out value="${currentUserId}" default="" />';
        console.log("Current user ID from model:", currentUserId);
        console.log("Target user ID for deletion:", targetUserId);
        
        if (currentUserId && targetUserId === currentUserId) {
            console.error("Cannot delete your own account");
            showAlert("Cannot delete your own account", 'danger');
            return;
        }
        
        // Add extra validation and debugging
        console.log('Attempting to delete user with ID:', targetUserId);
        
        // 构建明确的 URL - 使用字符串拼接而不是模板字符串
        const contextPath = "${pageContext.request.contextPath}";
        const deleteUrl = contextPath + "/users/delete/" + targetUserId;
        console.log('Delete URL:', deleteUrl);
        
        // Use a simple fetch instead of form data
        fetch(deleteUrl, {
            method: 'DELETE',
            headers: {
                'Content-Type': 'application/json',
                'Cache-Control': 'no-cache, no-store, must-revalidate'
            }
        })
        .then(response => {
            console.log('Response status:', response.status);
            const contentType = response.headers.get('content-type');
            const isJson = contentType && contentType.includes('application/json');
            
            if (!response.ok) {
                if (response.status === 404) {
                    throw new Error('Delete endpoint not found. Check server configuration.');
                }
                
                if (isJson) {
                    return response.json().then(data => {
                        console.log('Error response JSON:', data);
                        throw new Error(data.message || 'Failed to delete user');
                    });
                } else {
                    console.log('Error response is not JSON');
                    return response.text().then(text => {
                        console.log('Error response text:', text);
                        throw new Error('Server error: ' + response.status);
                    });
                }
            }
            
            // Always try to parse JSON first
            try {
                return response.json();
            } catch (e) {
                console.log('Response is not JSON, using default success message');
                return { success: true, message: 'User deleted successfully!' };
            }
        })
        .then(data => {
            console.log('Success response:', data);
            // Close the modal
            const modal = bootstrap.Modal.getInstance(document.getElementById('deleteConfirmModal'));
            modal.hide();
            
            // Show success message and reload the page
            showAlert(data.message || 'User deleted successfully!', 'success');
            setTimeout(() => {
                window.location.reload();
            }, 1500);
        })
        .catch(error => {
            console.error('Error:', error);
            showAlert(error.message || 'Error deleting user. Please try again.', 'danger');
            
            // Close the modal
            const modal = bootstrap.Modal.getInstance(document.getElementById('deleteConfirmModal'));
            modal.hide();
        });
    }
    
    function togglePasswordVisibility(fieldId) {
        const field = document.getElementById(fieldId);
        const type = field.getAttribute('type');
        
        field.setAttribute('type', type === 'password' ? 'text' : 'password');
        
        // Toggle the eye icon
        const icon = event.currentTarget.querySelector('i');
        if (icon) {
            icon.classList.toggle('bi-eye');
            icon.classList.toggle('bi-eye-slash');
        }
    }
    
    function showAlert(message, type) {
        const alertDiv = document.createElement('div');
        alertDiv.className = `alert alert-${type} alert-dismissible fade show`;
        alertDiv.role = 'alert';
        alertDiv.innerHTML = `
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        `;
        
        // Add to the page
        const alertContainer = document.querySelector('.content-container');
        alertContainer.insertBefore(alertDiv, alertContainer.firstChild);
        
        // Auto dismiss after 5 seconds
        setTimeout(() => {
            alertDiv.classList.remove('show');
            setTimeout(() => alertDiv.remove(), 150);
        }, 5000);
    }
</script>
