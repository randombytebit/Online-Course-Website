<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<link href="../stylesheets/comment.css" rel="stylesheet">

<%-- Content Area --%>
<div class="content">
    <div class="content-screen">
        <div class="courseMaterial-card">
            <div class="card-header">
                <div class="card-header-container">
                    <span class="card-title">Comments</span>
                </div>
                <div class="add-container">
                    <img src="../images/ic_add.svg" alt="Add course material">
                </div>
            </div>
            <div class="comment-page-table">
                <table class="table">
                    <tbody>
                    <c:if test="${not empty comments}">
                        <c:forEach items="${comments}" var="comment">
                            <tr>
                                <td>${comment.user.username}</td>
                                <td>${comment.content}}</td>
                                <td>
                                    <img src="<%=request.getContextPath()%>/images/ic_delete.svg" alt="delete" class="content-icon">
                                </td>
                            </tr>
                        </c:forEach>
                    </c:if>
                    <c:if test="${empty comments}">
                        <tr>
                            <td colspan="2" class="text-muted">No comments available</td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

