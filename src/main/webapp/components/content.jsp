<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>


<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<link href="${pageContext.request.contextPath}/stylesheets/content.css?v=<%=System.currentTimeMillis()%>" rel="stylesheet">
<!-- Content Area -->
<div class="content">
    <div class="content-screen">
        <div class="page_card">
            <div class="card-header">
                <div class="card-header-container">
                    <span class="card-title">Page</span>
                    <span class="card-count">${fn:length(lectures) + fn:length(polls)}</span>
                </div>
                <div class="edit-container">
                    <img src="<%=request.getContextPath()%>/images/ic_edit.svg" alt="pencilsquare" class="sidebar-icon">
                    <span class="edit-content">Edit page</span>
                </div>
            </div>
            <div class="content-row">
                <div class="content-column">
                    <div class="card-header-container">
                        <span class="card-title">Lectures</span>
                        <span class="card-count">${not empty lectures ? fn:length(lectures) : 0}</span>
                    </div>
                    <div class="table-container">
                        <table class="table">
                            <tbody>
                            <c:if test="${not empty lectures}">
                                <c:forEach items="${lectures}" var="lecture">
                                    <tr onclick="document.getElementById('form-${lecture.id}').submit();" style="cursor: pointer;">
                                        <td>Week ${lecture.week}</td>
                                        <td>
                                            <form id="form-${lecture.id}" action="<%=request.getContextPath()%>/select_lecture" method="post" style="display: none;">
                                                <input type="hidden" name="lectureid" value="${lecture.id}">
                                            </form>
                                            <img src="<%=request.getContextPath()%>/images/ic_more.svg" alt="more" class="content-icon">
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:if>
                            <c:if test="${empty lectures}">
                                <tr>
                                    <td colspan="2" class="text-muted">No lectures available</td>
                                </tr>
                            </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="content-column">
                    <div class="card-header-container">
                        <span class="card-title">Poll</span>
                        <span class="card-count">${not empty polls ? fn:length(polls) : 0}</span>
                    </div>
                    <div class="table-container">
                        <table class="table">
                            <tbody>
                            <c:if test="${not empty polls}">
                                <c:forEach items="${polls}" var="poll">
                                    <tr>
                                        <td>${poll.title}</td>
                                        <td>
                                            <c:if test="${not empty poll.content}">
                                                ${poll.content}
                                            </c:if>
                                        </td>
                                        <td>
                            <span class="badge ${poll.open ? 'bg-success' : 'bg-secondary'} rounded-pill">
                                    ${poll.open ? 'Open' : 'Closed'}
                            </span>
                                        </td>
                                        <td colspan="3" class="text-muted">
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
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:if>
                            <c:if test="${empty polls}">
                                <tr>
                                    <td colspan="3" class="text-muted">No Polls yet</td>
                                </tr>
                            </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <div class="comment-card">
            <div class="card-header">
                <div class="card-header-container">
                    <span class="card-title">Comment</span>
                    <span class="card-count">${not empty comments ? fn:length(comments) : 0}</span>
                </div>
                <div class="edit-container">
                    <img src="<%=request.getContextPath()%>/images/ic_edit.svg" alt="edit" class="sidebar-icon">
                    <span class="edit-content">Edit page</span>
                </div>
            </div>
            <div class="comment-table">
                <c:if test="${not empty comments}">
                    <c:forEach var="comment" items="${comments}">
                        <div class="comment-content">
                            <div class="student-name">${comment.user.username}</div>
                            <div class="comment">
                                <div class="comment-text">
                                        ${comment.content}
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:if>
                <c:if test="${empty comments}">
                    <p>No comments available.</p>
                </c:if>
            </div>
        </div>

        <div class="content-sidebar">
            <!-- Students Section -->
            <div class="card">
                <div class="card-header">
                    <div class="card-header-container">
                        <span class="card-title">Students</span>
                        <span class="card-count">
                        <c:set var="studentCount" value="0" />
                        <c:forEach var="user" items="${users}">
                            <c:if test="${user.userType == 'student'}">
                                <c:set var="studentCount" value="${studentCount + 1}" />
                            </c:if>
                        </c:forEach>
                        ${studentCount}
                        </span>
                    </div>
                </div>
                <div class="admin-table">
                    <c:forEach var="user" items="${users}">
                        <c:if test="${user.userType == 'student'}">
                            <div class="student-card">
                                <div class="student-name">${user.username}</div>
                                <div class="student-info">${user.email}</div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>
            </div>

            <!-- Admin and Teacher Section -->
            <div class="card" style="margin-top: 2rem;">
                <div class="card-header">
                    <div class="card-header-container">
                        <span class="card-title">Admins</span>
                        <span class="card-count">
                        <c:set var="adminTeacherCount" value="0" />
                        <c:forEach var="user" items="${users}">
                            <c:if test="${user.userType == 'admin' || user.userType == 'teacher'}">
                                <c:set var="adminTeacherCount" value="${adminTeacherCount + 1}" />
                            </c:if>
                        </c:forEach>
                        ${adminTeacherCount}
                    </span>
                    </div>
                </div>
                <div class="admin-table">
                    <c:forEach var="user" items="${users}">
                        <c:if test="${user.userType == 'admin' || user.userType == 'teacher'}">
                            <div class="student-card">
                                <div class="student-name">${user.username}</div>
                                <div class="student-info">${user.email}</div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>
</div>
