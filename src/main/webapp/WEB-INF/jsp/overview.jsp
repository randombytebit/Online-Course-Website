<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<div class="content-container overview-background">
    <h1 class="mb-4" id="welcome-message">
        <c:choose>
            <c:when test="${not empty sessionScope.authenticated && sessionScope.authenticated}">
                Welcome, ${sessionScope.firstName} ${sessionScope.lastName}!
            </c:when>
            <c:otherwise>
                Welcome, sign in to get started
            </c:otherwise>
        </c:choose>
    </h1>

    <div class="row">
        <div class="col-md-6 col-lg-4">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Lectures</h5>
                    <div class="list-group">
                        <c:forEach items="${lectures}" var="lecture">
                            <form id="lecture-select" action="${pageContext.request.contextPath}/select-lecture" method="post">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <input type="hidden" name="lectureId" value="${lecture.id}">
                                <button type="submit"
                                        class="list-group-item list-group-item-action
                                        ${lecture.id eq currentLecture.id ? 'active' : ''}">
                                    Week ${lecture.week}
                                </button>
                            </form>
                        </c:forEach>
                        <c:if test="${empty lectures}">
                            <div class="list-group-item text-muted">No lectures available</div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>

        <!-- Course Materials Section -->
        <div class="col-md-6 col-lg-4">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Course Materials</h5>
                    <div class="list-group">
                        <c:forEach items="${courseMaterials}" var="material">
                            <a href="javascript:void(0)" class="list-group-item list-group-item-action d-flex align-items-center material-item" data-material-id="${material.id}">
                                <i class="bi ${material.materialType eq 'pdf' ? 'bi-file-earmark-pdf' :
             material.materialType eq 'docx' || material.materialType eq 'doc' ? 'bi-file-earmark-word' :
             material.materialType eq 'pptx' || material.materialType eq 'ppt' ? 'bi-file-earmark-ppt' :
             material.materialType eq 'xlsx' || material.materialType eq 'xls' || material.materialType eq 'csv' ? 'bi-file-earmark-excel' :
             material.materialType eq 'zip' || material.materialType eq 'rar' || material.materialType eq '7z' ? 'bi-file-earmark-zip' :
             material.materialType eq 'url' ? 'bi-link-45deg' :
             material.materialType eq 'jpeg' || material.materialType eq 'jpg' || material.materialType eq 'png' || material.materialType eq 'gif' || material.materialType eq 'svg' ? 'bi-file-earmark-image' :
             material.materialType eq 'txt' ? 'bi-file-earmark-text' :
             material.materialType eq 'mp3' || material.materialType eq 'wav' || material.materialType eq 'ogg' ? 'bi-file-earmark-music' :
             material.materialType eq 'mp4' || material.materialType eq 'mov' || material.materialType eq 'avi' ? 'bi-file-earmark-play' :
             material.materialType eq 'js' || material.materialType eq 'html' || material.materialType eq 'css' || material.materialType eq 'java' || material.materialType eq 'py' ? 'bi-file-earmark-code' :
             'bi-file-earmark'} me-2"></i>

                                    ${material.materialName}
                            </a>
                        </c:forEach>
                        <c:if test="${empty courseMaterials}">
                            <div class="list-group-item text-muted">No materials available</div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>

        <!-- Active Polls Section -->
        <div class="col-md-6 col-lg-4">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Active Polls</h5>
                    <div class="list-group">
                        <c:forEach items="${polls}" var="poll">
                            <a href="javascript:void(0)" class="list-group-item list-group-item-action poll-item" data-poll-id="${poll.id}">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>${poll.title}</div>
                                    <span class="badge ${poll.open ? 'bg-success' : 'bg-secondary'} rounded-pill">
                                            ${poll.open ? 'Open' : 'Closed'}
                                    </span>
                                </div>
                                <c:if test="${not empty poll.content}">
                                    <div class="small text-muted mt-1">${poll.content}</div>
                                </c:if>
                                <small class="text-muted">
                                    <c:choose>
                                        <c:when test="${!poll.open}">
                                            Closed
                                        </c:when>
                                        <c:otherwise>
                                            <c:choose>
                                                <c:when test="${poll.remainingDays > 7}">
                                                    Closes in ${poll.remainingDays} days
                                                </c:when>
                                                <c:when test="${poll.remainingDays > 0}">
                                                    <span class="text-warning">
                                                        Closing soon • ${poll.remainingDays} day<c:if test="${poll.remainingDays > 1}">s</c:if> left
                                                    </span>
                                                </c:when>
                                                <c:when test="${poll.remainingHours > 0}">
                                                    <span class="text-danger">
                                                        Closing very soon • ${poll.remainingHours} hour<c:if test="${poll.remainingHours > 1}">s</c:if> left
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-danger">
                                                        Closing in less than an hour
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:otherwise>
                                    </c:choose>
                                </small>
                            </a>
                        </c:forEach>
                        <c:if test="${empty polls}">
                            <a href="#" class="list-group-item list-group-item-action">
                                <div>No Polls yet</div>
                            </a>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        // Handle poll item clicks
        const pollItems = document.querySelectorAll('.poll-item');
        pollItems.forEach(item => {
            item.addEventListener('click', function(event) {
                event.preventDefault();
                const pollId = this.getAttribute('data-poll-id');
                handleProtectedItemClick('<%=request.getContextPath()%>/poll/' + pollId);
            });
        });

        // Handle course material item clicks
        const materialItems = document.querySelectorAll('.material-item');
        materialItems.forEach(item => {
            item.addEventListener('click', function(event) {
                event.preventDefault();
                const materialId = this.getAttribute('data-material-id');
                handleProtectedItemClick('<%=request.getContextPath()%>/course-materials/' + materialId);
            });
        });

        // Function to handle protected item clicks
        function handleProtectedItemClick(targetUrl) {
            // Get authentication status from a data attribute we'll add to body
            const isAuthenticated = document.body.getAttribute('data-authenticated') === 'true';
            
            if (isAuthenticated) {
                // User is authenticated, navigate to the target URL
                window.location.href = targetUrl;
            } else {
                // User is not authenticated, show login modal instead of redirecting to error page
                if (typeof showLoginModal === 'function') {
                    // Store the target URL to redirect after login
                    sessionStorage.setItem('redirectAfterLogin', targetUrl);
                    showLoginModal('Authentication Required', 'Please log in to access this content');
                }
            }
        }
    });
</script>
