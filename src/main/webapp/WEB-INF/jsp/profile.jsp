<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    pageContext.setAttribute("formatter", DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
%>

<style>
    .card {
        padding: 16px;
        margin-bottom: 20px;
    }
    .row {
        margin-bottom: 15px;
    }
    .alert {
        margin-bottom: 15px;
    }
</style>

    <title>Profile - ${user.username}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/voteHistoryView.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">


<div class="content-container">
    <h2 style="margin-bottom: 16px">Your Profile</h2>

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

    <h3>${user.username}</h3>

    <form action="${pageContext.request.contextPath}/profile/update" method="post">
        <div class="card">
            <h3>Personal Information</h3>
            
            <!-- Hidden fields to preserve data -->
            <input type="hidden" name="id" value="${user.id}">
            <input type="hidden" name="username" value="${user.username}">
            
            <div class="row">
                <div class="col-md-6">
                    <label for="lastName">Last Name</label>
                    <div class="input-group">
                        <input type="text" class="form-control" id="lastName" name="lastName" 
                               value="${user.lastName}" required>
                        <span class="input-group-text">
                            <i class="bi bi-pencil"></i>
                        </span>
                    </div>
                </div>

                <div class="col-md-6">
                    <label for="firstName">First Name</label>
                    <div class="input-group">
                        <input type="text" class="form-control" id="firstName" name="firstName" 
                               value="${user.firstName}" required>
                        <span class="input-group-text">
                            <i class="bi bi-pencil"></i>
                        </span>
                    </div>
                </div>
            </div>

            <c:if test="${user.userType == 'student'}">
                <div class="row">
                    <div class="col-12">
                        <label for="phoneNumber">Phone Number</label>
                        <div class="input-group">
                            <input type="tel" class="form-control" id="phoneNumber" name="phoneNumber"
                                   value="${student.phoneNumber}" required>
                            <span class="input-group-text">
                                <i class="bi bi-telephone"></i>
                            </span>
                        </div>
                    </div>
                </div>
            </c:if>

            <div class="row">
                <div class="col-12">
                    <label for="email">Email Address</label>
                    <div class="input-group">
                        <input type="email" class="form-control" id="email" name="email"
                               value="${user.email}" required>
                        <span class="input-group-text">
                            <i class="bi bi-pencil"></i>
                        </span>
                    </div>
                </div>
            </div>

            <div class="row mt-3">
                <div class="col-12">
                    <button type="submit" class="btn btn-primary">
                        Save Changes
                    </button>
                </div>
            </div>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
