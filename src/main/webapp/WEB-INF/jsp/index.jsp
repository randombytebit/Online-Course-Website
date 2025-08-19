<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate">
    <meta http-equiv="Pragma" content="no-cache">
    <meta http-equiv="Expires" content="0">
    <title>Online Learning Platform</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/stylesheets/defined-styles.css?v=<%=System.currentTimeMillis()%>" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/stylesheets/index.css?v=<%=System.currentTimeMillis()%>" rel="stylesheet">
    <!-- Additional CSS for components will be included in their respective JSP files -->

    <% String activePage = (String) request.getAttribute("activePage"); %>

    <!-- Include the alerts.js file -->
    <script src="${pageContext.request.contextPath}/res/alerts.js?v=<%=System.currentTimeMillis()%>"></script>
</head>
<style>
/* Additional layout styles */
body {
    margin: 0;
    padding: 0;
    overflow: hidden;
}

.page-container {
    display: flex;
    flex-direction: column;
    height: 100vh;
}

.main-area-container {
    display: flex;
    flex: 1;
    overflow: hidden;
}

.main-content {
    flex: 1;
    padding: 20px;
    overflow-y: auto;
}
</style>
<c:set var="authStatus" value="${sessionScope.authenticated == true ? 'true' : 'false'}" />
<body data-authenticated="${authStatus}">

<div class="page-container">
    <!-- Top Bar -->
    <jsp:include page="../../components/topBar.jsp" />
    
    <!-- Main area with sidebar and content -->
    <div class="main-area-container">
        <!-- Sidebar -->
        <jsp:include page="../../components/sidebar.jsp" />
        
        <!-- Main Content -->
        <div class="main-content">

            <c:if test="${empty pageView}">
                <c:choose>
                    <c:when test="${activePage == 'overView' || empty activePage}">
                        <jsp:include page="../../WEB-INF/jsp/overview.jsp" />
                    </c:when>
                    <c:when test="${activePage == 'user'}">
                        <jsp:include page="../../components/user.jsp" />
                    </c:when>
                    <c:when test="${activePage == 'pollHistory'}">
                        <jsp:include page="../../WEB-INF/jsp/voteHistorySelf.jsp" />
                    </c:when>
                    <c:when test="${activePage == 'courseMaterial'}">
                        <jsp:include page="../../WEB-INF/jsp/courseMaterial.jsp" />
                    </c:when>
                    <c:when test="${activePage == 'commentHistory'}">
                        <jsp:include page="../../WEB-INF/jsp/commentActivitySelf.jsp" />
                    </c:when>
                    <c:when test="${activePage == 'commentActivity'}">
                        <jsp:include page="../../WEB-INF/jsp/commentHistoryIndex.jsp" />
                    </c:when>
                    <c:when test="${activePage == 'poll'}">
                        <jsp:include page="../../WEB-INF/jsp/pollIndex.jsp" />
                    </c:when>
                    <c:when test="${activePage == 'pollActivity'}">
                        <jsp:include page="../../WEB-INF/jsp/voteActivityIndex.jsp" />
                    </c:when>
                    <c:otherwise>
                        <!-- Optional: fallback view -->
                        <jsp:include page="../../components/overview.jsp" />
                    </c:otherwise>
                </c:choose>
            </c:if>

            <c:if test="${!empty pageView}">
                <jsp:include page="${pageView}" />
            </c:if>


        </div>
    </div>
    
    <div id="alertContainer" class="position-fixed" style="bottom: 20px; right: 20px; z-index: 1050; display: none;">
        <!-- Alerts will be dynamically inserted here -->
    </div>
</div>

<jsp:include page="../../components/loginModal.jsp" />
<jsp:include page="../../components/registerModal.jsp" />

</body>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        // Get the "showLogin" parameter value from server-side and assign to a JS variable
        const showLogin = '<%= request.getParameter("showLogin") %>';
        const loginSuccess = '<%= request.getParameter("loginSuccess") %>';

        if (showLogin === 'true') {
            showLoginModal();
        }
        
        if (loginSuccess === 'true') {
            if (typeof showSuccessAlert === 'function') {
                showSuccessAlert('Login Successful', 'Welcome! You have successfully logged in.');
            }
        }

        // Note: URL parameter alerts are now handled by alerts.js
    });

    // Global variable to hold authentication state
    const isAuthenticated = <%= Boolean.TRUE.equals(session.getAttribute("authenticated")) %>;
    const currentUserType = '<%= session.getAttribute("userType") != null ? session.getAttribute("userType") : "" %>';
    
    function checkIsAuthenticated() {
        if (isAuthenticated) {
            return true;
        } else {
            showLoginModal('Authentication Required', 'Log in to continue');
            return false;
        }
    }
    
    function updateAuthUI() {
        // This function will be called after successful login/logout
        // Reload the page to reflect authentication changes
        window.location.reload();
    }
</script>

<!-- Ensure Bootstrap JS is included -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</html>
