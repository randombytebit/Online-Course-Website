<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!-- Include Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<link href="${pageContext.request.contextPath}/stylesheets/topbar.css?v=<%=System.currentTimeMillis()%>" rel="stylesheet">

<!-- Include the user menu component -->
<%@ include file="userMenu.jsp" %>

<header>
  <div class="block">
    <div class="logo-container">
      <img src="<%=request.getContextPath()%>/images/ic_design_and_develop.svg" alt="Logo" class="logo">
      <div class="text-container">
        <div class="logo-text">COMP S380F</div>
        <div class="logo-subtext">Design & Develop</div>
      </div>
    </div>
  </div>

  <div class="user-container" onclick="handleUserClick(event)">
    <img src="<%=request.getContextPath()%>/images/ic_default_profile.svg" alt="User Avatar" class="user-avatar">
    <div>
      <div class="text-container">
        <div class="user-name">
          <c:choose>
            <c:when test="${not empty sessionScope.authenticated && sessionScope.authenticated}">
              ${sessionScope.firstName} ${sessionScope.lastName}
            </c:when>
            <c:otherwise>
              Sign In to get started
            </c:otherwise>
          </c:choose>
        </div>

        <div class="user-welcome">
          <c:choose>
            <c:when test="${not empty sessionScope.authenticated && sessionScope.authenticated}">
              Hello, Welcome back!
            </c:when>
            <c:otherwise>
              Discover more in course
            </c:otherwise>
          </c:choose>
        </div>
      </div>
    </div>
</div>

  <div class="search-container">
    <div class="search-box">
      <img src="<%=request.getContextPath()%>/images/ic_search.svg" style="background-color: #E9ECEF" alt="Logo-sm" class="logo-sm">
      <input type="text" placeholder="Search" class="search-input">
    </div>
  </div>

  <div class="notification-container">
    <div class="notification-box">
      <img src="<%=request.getContextPath()%>/images/ic_notification.svg" alt="Logo-sm" class="logo-sm">
      <span class="notification-count">6</span>
    </div>
  </div>
</header>

<script>
  function handleUserClick(event) {
    const isAuthenticated = ${sessionScope.authenticated ? 'true' : 'false'};

    if (!isAuthenticated) {
      showLoginModal();
    } else {
      toggleUserMenu(event);
    }
  }

  // Add cursor pointer to user container when authenticated
  document.addEventListener('DOMContentLoaded', function() {
    const userContainer = document.querySelector('.user-container');
    const isAuthenticated = ${sessionScope.authenticated ? 'true' : 'false'};
    
    if (isAuthenticated) {
      userContainer.style.cursor = 'pointer';
    }
  });
</script>
