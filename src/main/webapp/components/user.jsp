<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<link href="../stylesheets/user.css" rel="stylesheet">

<%-- Content Area --%>
<div class="content">
    <div class="content-screen">
        <div class="student-card">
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
            <div class="student-table">
                <c:forEach items="${users}" var="user" varStatus="status">
                    <c:if test="${user.userType == 'student'}">
                        <div class="card-result">
                            <div class="user_name-container">
                                <div class="student-fullname">
                                        ${user.firstName} ${user.lastName}
                                </div>
                                <div class="student-username">
                                        ${user.username}
                                </div>
                            </div>
                            <div class="email_password-container" style="padding-inline: 10px">
                                <div class="student-email">
                                        ${user.email}
                                </div>
                            </div>
                            <div class="email_password-container">
                                <div class="student-password">
                                    <input type="text" id="passwordInput${status.index}" value="${user.hashedPassword}" class="passwordInput"  readonly>
                                    <button type="button" id="togglePassword${status.index}" class="visible-icon">
                                        <img src="../images/ic_eye_visible.svg" alt="Toggle Password Visibility">
                                    </button>
                                </div>
                            </div>
                            <div>
                                <img src="../images/ic_delete.svg" alt="delete" class="content-icon">
                            </div>
                        </div>
                    </c:if>
                </c:forEach>
            </div>
        </div>

        <div class="admin-card">
            <div class="card-header">
                <div class="card-header-container">
                    <span class="card-title">Admins and Teachers</span>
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
            <div class="student-table">
                <c:forEach items="${users}" var="user" varStatus="status">
                    <c:if test="${user.userType == 'admin' || user.userType == 'teacher'}">
                        <div class="card-result">
                            <div class="user_name-container">
                                <div class="student-fullname">
                                        ${user.firstName} ${user.lastName}
                                </div>
                                <div class="student-username">
                                        ${user.username}
                                </div>
                            </div>
                            <div class="email_password-container" style="padding-inline: 10px">
                                <div class="student-email">
                                        ${user.email}
                                </div>
                            </div>
                            <div class="email_password-container">
                                <div class="student-password">
                                    <input type="text" id="passwordInput${status.index}" value="${user.hashedPassword}" class="passwordInput" readonly>
                                    <img src="../images/ic_eye_visible.svg" alt="Toggle Password Visibility" class="visible-icon" id="togglePassword${status.index}">
                                </div>
                            </div>
                            <div>
                                <img src="../images/ic_delete.svg" alt="delete" class="content-icon"  onclick="deleteUser('${user.id}')">
                            </div>
                        </div>
                    </c:if>
                </c:forEach>
            </div>
        </div>
    </div>
</div>

<script>
    function deleteUser(userId) {
        if (confirm("Are you sure you want to delete this user?")) {
            fetch(`/users/delete/${userId}`, {
                method: 'DELETE'
            })
                .then(response => {
                    if (response.ok) {
                        alert("User deleted successfully.");
                        location.reload(); // Refresh the page
                    } else {
                        alert("Failed to delete user.");
                    }
                })
                .catch(error => {
                    console.error("Error:", error);
                    alert("An error occurred while deleting the user.");
                });
        }
    }
</script>

