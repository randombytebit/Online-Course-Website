<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    pageContext.setAttribute("formatter", DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
%>

    <title>Title</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/voteHistoryView.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">

<div class="content-container">

    <h2 style="margin-bottom: 16px">Poll Activity View</h2>
    <div class="row">
        <div class="col-md-6">
            <div class="card">
                <div class="card-body">
                    <h5>View By Poll <span class="badge bg-secondary rounded-pill">
                        ${fn:length(pollEntries)}
                    </span></h5>
                    <div class="list-group">
                        <c:set var="pollCurrentPage" value="${pollCurrentPage != null ? pollCurrentPage : 1}"/>
                        <c:set var="pollStartIndex" value="${(pollCurrentPage - 1) * 15}"/>
                        <c:set var="pollEndIndex" value="${pollStartIndex + 14}"/>

                        <c:forEach items="${pollEntries}" var="pollEntry" begin="${pollStartIndex}"
                                   end="${pollEndIndex}">
                            <a href="${pageContext.request.contextPath}/pollActivity/${pollEntry.id}"
                               class="list-group-item list-group-item-action">
                                <div>
                                    <p>${pollEntry.title}</p>
                                    <small class="text-muted">${pollEntry.creationTime.format(formatter)}</small>
                                </div>
                            </a>
                        </c:forEach>

                        <c:if test="${empty pollEntries}">
                            <div class="list-group-item text-muted">No Polls to show</div>
                        </c:if>

                        <c:if test="${fn:length(pollEntries) > 15}">
                            <div class="d-flex justify-content-between mt-3">
                                <form action="${pageContext.request.contextPath}/pollActivity" method="POST"
                                      style="display: inline;">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <input type="hidden" name="pollPage" value="${pollCurrentPage - 1}">
                                    <button type="submit"
                                            class="btn btn-sm btn-secondary" ${pollCurrentPage <= 1 ? 'disabled' : ''}>
                                        &laquo; Previous
                                    </button>
                                </form>

                                <span class="align-self-center">
                                    Page ${pollCurrentPage} of ${Math.ceil(fn:length(pollEntries) / 15)}
                                </span>

                                <form action="${pageContext.request.contextPath}/pollActivity" method="POST"
                                      style="display: inline;">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <input type="hidden" name="pollPage" value="${pollCurrentPage + 1}">
                                    <button type="submit" class="btn btn-sm btn-secondary"
                                        ${pollEndIndex >= fn:length(pollEntries) - 1 ? 'disabled' : ''}>
                                        Next &raquo;
                                    </button>
                                </form>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card">
                <div class="card-body">
                    <h5>View By User <span class="badge bg-secondary rounded-pill">
                        ${fn:length(userEntries)}
                    </span></h5>
                    <div class="list-group">
                        <c:set var="currentPage" value="${currentPage != null ? currentPage : 1}"/>
                        <c:set var="startIndex" value="${(currentPage - 1) * 15}"/>
                        <c:set var="endIndex" value="${startIndex + 14}"/>

                        <c:forEach items="${userEntries}" var="userEntry" begin="${startIndex}" end="${endIndex}">
                            <a href="${pageContext.request.contextPath}/pollActivity/user/${userEntry.id}"
                               class="list-group-item list-group-item-action">
                                <div>
                                    <p>${userEntry.lastName} ${userEntry.firstName} (${userEntry.userType})</p>
                                    <small class="text-muted">${userEntry.username}</small>
                                </div>
                            </a>
                        </c:forEach>

                        <c:if test="${empty userEntries}">
                            <div class="list-group-item text-muted">No Users to show</div>
                        </c:if>

                        <c:if test="${fn:length(userEntries) > 15}">
                            <div class="d-flex justify-content-between mt-3">
                                <form action="${pageContext.request.contextPath}/pollActivity" method="POST"
                                      style="display: inline;">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <input type="hidden" name="page" value="${currentPage - 1}">
                                    <button type="submit"
                                            class="btn btn-sm btn-secondary" ${currentPage <= 1 ? 'disabled' : ''}>
                                        &laquo; Previous
                                    </button>
                                </form>

                                <span class="align-self-center">
            Page ${currentPage} of ${Math.ceil(fn:length(userEntries) / 15)}
        </span>

                                <form action="${pageContext.request.contextPath}/pollActivity" method="POST"
                                      style="display: inline;">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <input type="hidden" name="page" value="${currentPage + 1}">
                                    <button type="submit" class="btn btn-sm btn-secondary"
                                        ${endIndex >= fn:length(userEntries) - 1 ? 'disabled' : ''}>
                                        Next &raquo;
                                    </button>
                                </form>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>

    </div>
</div>
