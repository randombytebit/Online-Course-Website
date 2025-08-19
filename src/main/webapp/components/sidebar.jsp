<%--
  Created by IntelliJ IDEA.
  User: satanxero
  Date: 4/3/25
  Time: 14:20
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<link rel="stylesheet" href="../stylesheets/defined-styles.css">
<link href="${pageContext.request.contextPath}/stylesheets/sidebar.css?v=<%=System.currentTimeMillis()%>" rel="stylesheet">
<% 
  String activePage = (String) request.getAttribute("activePage"); 
  boolean isAuthenticated = Boolean.TRUE.equals(session.getAttribute("authenticated"));
%>

<div class="sidebar">
    <div class="sidebar-item <%= "overView".equals(activePage) ? "active" : "" %>" id="sideBar-item-overView">
        <img src="<%=request.getContextPath()%>/images/ic_overview.svg" alt="overview" class="sidebar-icon">
        <span class="sidebar-content">Overview</span>
    </div>
    <% if (session.getAttribute("userType") != null &&
          (session.getAttribute("userType").equals("teacher") ||
           session.getAttribute("userType").equals("admin"))) { %>
    <div class="sidebar-item <%= "user".equals(activePage) ? "active" : "" %>" id="sideBar-item-user">
        <img src="<%=request.getContextPath()%>/images/ic_user.svg" alt="users" class="sidebar-icon">
        <span class="sidebar-content">Users</span>
    </div>
    <div class="sidebar-item <%= "pollHistory".equals(activePage) ? "active" : "" %>" id="sideBar-item-pollHistory">
        <img src="<%=request.getContextPath()%>/images/ic_history.svg" alt="poll history" class="sidebar-icon">
        <span class="sidebar-content">Poll History</span>
    </div>

    <div class="sidebar-item <%= "pollActivity".equals(activePage) ? "active" : "" %>" id="sideBar-item-pollActivity">
        <img src="<%=request.getContextPath()%>/images/ic_history.svg" alt="poll history" class="sidebar-icon">
        <span class="sidebar-content">Poll Activity</span>
    </div>

    <div class="sidebar-item <%= "commentActivity".equals(activePage) ? "active" : "" %>" id="sideBar-item-commentActivity">
        <img src="<%=request.getContextPath()%>/images/ic_comment.svg" alt="comments" class="sidebar-icon">
        <span class="sidebar-content">Comment Activity</span>
    </div>
    <% } %>
    <div class="sidebar-item <%= "courseMaterial".equals(activePage) ? "active" : "" %>" id="sideBar-item-courseMaterial">
        <img src="<%=request.getContextPath()%>/images/ic_coursematerial.svg" alt="course materials"
             class="sidebar-icon">
        <span class="sidebar-content">Course materials</span>
    </div>
    <div class="sidebar-item <%= "commentHistory".equals(activePage) ? "active" : "" %>" id="sideBar-item-comment">
        <img src="<%=request.getContextPath()%>/images/ic_comment.svg" alt="comments" class="sidebar-icon">
        <span class="sidebar-content">Comment History</span>
    </div>
    <div class="sidebar-item <%= "poll".equals(activePage) ? "active" : "" %>" id="sideBar-item-poll">
        <img src="<%=request.getContextPath()%>/images/ic_poll.svg" alt="polls" class="sidebar-icon">
        <span class="sidebar-content">Polls</span>
    </div>
</div>

<script>
    // Function to check authentication and show login modal if needed
    function handleSidebarClick(itemId, targetUrl) {
        // Get authentication status from server-side
        const isAuthenticated = <%= isAuthenticated ? "true" : "false" %>;
        
        // Set active state
        setActive(itemId);
        
        if (itemId === "sideBar-item-overView") {
            // Overview page is always accessible
            window.location.href = targetUrl;
        } else if (isAuthenticated) {
            // User is logged in, navigate to the target
            window.location.href = targetUrl;
        } else {
            // User is not logged in, show login modal
            showLoginModal('Authentication Required', 'Please log in to access this feature');
            // Store the URL to redirect after login
            sessionStorage.setItem('redirectAfterLogin', targetUrl);
            return false;
        }
    }
    
    // Function to remove 'active' class from all sidebar items
    function setActive(itemId) {
        // Get all sidebar items
        const items = document.querySelectorAll('.sidebar-item');

        // Remove 'active' class from all items
        items.forEach(item => {
            item.classList.remove('active');
        });

        // Add 'active' class to the clicked item
        const element = document.getElementById(itemId);
        if (element) {
            element.classList.add('active');
        }
    }

    // Event listeners for sidebar items - Common for all user types
    document.getElementById("sideBar-item-overView").onclick = function () {
        handleSidebarClick("sideBar-item-overView", "<%=request.getContextPath()%>/index");
    }
    
    document.getElementById("sideBar-item-courseMaterial").onclick = function() {
        handleSidebarClick("sideBar-item-courseMaterial", "<%=request.getContextPath()%>/course-materials");
    }

    document.getElementById("sideBar-item-comment").onclick = function() {
        handleSidebarClick("sideBar-item-comment", "<%=request.getContextPath()%>/comments/history");
    }

    document.getElementById("sideBar-item-poll").onclick = function() {
        handleSidebarClick("sideBar-item-poll", "<%=request.getContextPath()%>/poll");
    }
    
    <% if (session.getAttribute("userType") != null &&
          (session.getAttribute("userType").equals("teacher") ||
           session.getAttribute("userType").equals("admin"))) { %>
    // Event listeners for teacher/admin only sidebar items
    document.getElementById("sideBar-item-user").onclick = function() {
        handleSidebarClick("sideBar-item-user", "<%=request.getContextPath()%>/user");
    }

    document.getElementById("sideBar-item-pollHistory").onclick = function () {
        handleSidebarClick("sideBar-item-pollHistory", "<%=request.getContextPath()%>/pollHistory");
    }

    document.getElementById("sideBar-item-pollActivity").onclick = function () {
        handleSidebarClick("sideBar-item-pollActivity", "<%=request.getContextPath()%>/pollActivity");
    }
    
    document.getElementById("sideBar-item-commentActivity").onclick = function() {
        handleSidebarClick("sideBar-item-commentActivity", "<%=request.getContextPath()%>/comments/history/all");
    }
    <% } %>
</script>



