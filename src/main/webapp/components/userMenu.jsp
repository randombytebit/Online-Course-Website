<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">

<style>
    .user-menu {
        display: none;
        position: absolute;
        background-color: white;
        border: 1px solid #D9D9D9;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        width: 200px;
        z-index: 1001;
        span {
            font-size: 10px;
            font-weight: bold;
        }
    }

    .user-menu.show {
        display: block;
    }

    .user-menu-header {
        padding: 12px 16px;
        border-bottom: 1px solid #D9D9D9;
    }

    .user-menu-name {
        font-family: "General Sans Semibold";
        font-size: 14px;
        color: #343A40;
        margin-bottom: 4px;
    }

    .user-menu-item {
        padding: 12px 16px;
        display: flex;
        align-items: center;
        cursor: pointer;
        transition: background-color 0.2s;
    }

    .user-menu-item:hover {
        background-color: var(--primary);
        i, span, .logout-item {
            color: var(--on-primary);
        }
    }

    .user-menu-item i {
        margin-right: 12px;
        color: #68717A;
    }

    .user-menu-item span {
        font-family: "General Sans Semibold";
        font-size: 14px;
        color: #343A40;
    }

    .user-menu-divider {
        height: 1px;
        background-color: var(--surface);
    }

    .logout-item {
        color: var(--error) !important;
    }

    .user-role-badge {
        display: inline-block;
        padding: 2px 8px;
        border-radius: 4px;
        font-size: 12px;
        font-family: "General Sans";
        background-color: #E9ECEF;
        color: #68717A;
        margin-top: 4px;
    }
</style>

<div id="userMenu" class="user-menu">
    <div class="user-menu-header">
        <div class="user-menu-name">
            ${sessionScope.firstName} ${sessionScope.lastName}
        </div>
        <c:if test="${not empty sessionScope.userType}">
            <div class="user-role-badge">${sessionScope.userType}</div>
        </c:if>
    </div>
    
    <a class="user-menu-item" href="${pageContext.request.contextPath}/pollHistory">
        <i class="bi bi-person-circle"></i>
        <span>Poll History</span>
    </a>
    
    <div class="user-menu-divider"></div>

    <a class="user-menu-item" href="${pageContext.request.contextPath}/profile">
        <i class="bi bi-person-circle"></i>
        <span>Profile</span>
    </a>

    <div class="user-menu-divider"></div>
    
    <div class="user-menu-item" onclick="logout()">
        <i class="bi bi-box-arrow-left"></i>
        <span class="logout-item">Logout</span>
    </div>
</div>

<script>
    let userMenu = document.getElementById('userMenu');
    let isMenuVisible = false;

    // Function to show/hide menu
    function toggleUserMenu(event) {
        if (!isMenuVisible) {
            // Position the menu below the user container
            const userContainer = event.currentTarget;
            const rect = userContainer.getBoundingClientRect();
            userMenu.style.top = (rect.bottom + window.scrollY) + 'px';
            userMenu.style.left = (rect.left + window.scrollX) + 'px';
            
            userMenu.classList.add('show');
            isMenuVisible = true;
            
            // Add click event listener to document to close menu when clicking outside
            setTimeout(() => {
                document.addEventListener('click', closeMenuOnClickOutside);
            }, 0);
        }
    }

    // Function to close menu when clicking outside
    function closeMenuOnClickOutside(event) {
        if (!userMenu.contains(event.target) && !event.target.closest('.user-container')) {
            userMenu.classList.remove('show');
            isMenuVisible = false;
            document.removeEventListener('click', closeMenuOnClickOutside);
        }
    }

    // Logout function
    function logout() {
        fetch('<%=request.getContextPath()%>/api/logout', {
            method: 'POST',
            headers: {
                'X-Requested-With': 'XMLHttpRequest'
            },
            credentials: 'same-origin'
        })
        .then(response => {
            if (response.ok) {
                // Show alert if the function exists
                if (typeof showInfoAlert === 'function') {
                    showInfoAlert('Logout Successful', 'You have been successfully logged out.');
                    // Add a small delay before redirecting to allow the alert to be seen
                    setTimeout(() => {
                        window.location.href = '<%=request.getContextPath()%>/?logoutSuccess=true';
                    }, 500);
                } else {
                    window.location.href = '<%=request.getContextPath()%>/?logoutSuccess=true';
                }
            } else {
                console.error('Logout failed');
                if (typeof showErrorAlert === 'function') {
                    showErrorAlert('Logout Failed', 'There was a problem logging you out. Please try again.');
                }
            }
        })
        .catch(error => {
            console.error('Error during logout:', error);
            if (typeof showErrorAlert === 'function') {
                showErrorAlert('Logout Error', 'An error occurred during logout.');
            }
            // Fallback: redirect anyway
            setTimeout(() => {
                window.location.href = '<%=request.getContextPath()%>/';
            }, 1000);
        });
    }
</script>
