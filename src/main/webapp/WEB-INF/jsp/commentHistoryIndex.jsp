<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
    .user-role-badge {
        display: inline-block;
        padding: 2px 8px;
        border-radius: 4px;
        font-size: 12px;
        font-family: "General Sans";
        background-color: #E9ECEF;
        color: #68717A;
        margin-left: 8px;
    }
</style>
<meta charset="UTF-8">
<title>Comment History</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/voteHistoryView.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/comment.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


<div class="content-container">

    <div class="title-div">
        <img src="${pageContext.request.contextPath}/images/ic_arrow_back.svg" alt="Back Button" id="img_navBt_back"
             onclick="history.back()">
        <h2>Comment Activity</h2>
    </div>

    <div class="row">

        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <h5>View By Poll <span class="badge bg-secondary rounded-pill">
                        ${fn:length(pollComments)}
                    </span></h5>
                    <div class="list-group">
                        <c:set var="pollCurrentPage" value="${param.pollPage != null ? param.pollPage : 1}"/>
                        <c:set var="pollStartIndex" value="${(pollCurrentPage - 1) * 8}"/>
                        <c:set var="pollEndIndex" value="${pollStartIndex + 7}"/>

                        <c:forEach items="${pollComments}" var="pollComment" begin="${pollStartIndex}"
                                   end="${pollEndIndex}">
                            <div class="list-group-item">
                                <div>
                                    <div class="comment-header" style="display: flex">
                                        <div class="user-info" style="flex-grow: 1">
                                            <h6 class="mb-1 fw-bold">${pollComment.username}</h6>
                                            <div class="user-role-badge">${pollComment.getUserType()}</div>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/comments/delete/${pollComment.id}"
                                              method="POST" style="display: inline;"
                                              onsubmit="return confirm('Are you sure you want to delete this comment?');">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                            <input type="hidden" name="returnUrl" value="/comments/history/all"/>
                                            <button type="submit" class="btn p-0 delete-icon" title="Delete comment">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                    <p>${pollComment.content}</p>
                                    <c:if test="${not empty commentPollInfo[pollComment.id]}">
                                        <div class="lecture-info">
                                            <small class="badge bg-light text-dark">
                                                ${commentPollInfo[pollComment.id]}
                                            </small>
                                        </div>
                                    </c:if>
                                    <small class="text-muted"><fmt:parseDate value="${pollComment.commentDate}"
                                                                             pattern="yyyy-MM-dd'T'HH:mm"
                                                                             var="parsedDate" type="both"/>
                                        <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd HH:mm"/></small>
                                </div>
                            </div>
                        </c:forEach>

                        <c:if test="${empty pollComments}">
                            <div class="list-group-item text-muted">No comment record</div>
                        </c:if>
                    </div>

                    <c:if test="${fn:length(pollComments) > 8}">
                        <div class="d-flex justify-content-between mt-3">
                            <form action="${pageContext.request.contextPath}/comments/history/all" method="POST"
                                  style="display: inline;">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <input type="hidden" name="pollPage" value="${pollCurrentPage - 1}"/>
                                <input type="hidden" name="page" value="${currentPage}"/>
                                <input type="hidden" name="lecturePage" value="${lecturePage}"/>
                                <input type="hidden" name="commentPage" value="${commentPage}"/>
                                <button type="submit" class="btn btn-sm btn-secondary"
                                    ${pollCurrentPage <= 1 ? 'disabled' : ''}>
                                    &laquo; Previous
                                </button>
                            </form>

                            <span class="align-self-center">
                                Page ${pollCurrentPage} of ${Math.ceil(fn:length(pollComments) / 8)}
                            </span>

                            <form action="${pageContext.request.contextPath}/comments/history/all" method="POST"
                                  style="display: inline;">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <input type="hidden" name="pollPage" value="${pollCurrentPage + 1}"/>
                                <!-- Preserve other pagination states -->
                                <input type="hidden" name="page" value="${currentPage}"/>
                                <input type="hidden" name="lecturePage" value="${lecturePage}"/>
                                <input type="hidden" name="commentPage" value="${commentPage}"/>
                                <button type="submit" class="btn btn-sm btn-secondary"
                                    ${pollEndIndex >= fn:length(pollComments) - 1 ? 'disabled' : ''}>
                                    Next &raquo;
                                </button>
                            </form>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <h5>View By Lecture</h5>
                    <div class="list-group">
                        <c:set var="lectureCurrentPage" value="${param.lecturePage != null ? param.lecturePage : 1}"/>
                        <c:set var="lectureStartIndex" value="${(lectureCurrentPage - 1) * 8}"/>
                        <c:set var="lectureEndIndex" value="${lectureStartIndex + 7}"/>

                        <c:forEach items="${lectureComments}" var="lectureComment"
                                   begin="${lectureStartIndex}" end="${lectureEndIndex}">
                            <div class="list-group-item">
                                <div>
                                    <div class="comment-header" style="display: flex">
                                        <div class="user-info" style="flex-grow: 1">
                                            <h6 class="mb-1 fw-bold">${lectureComment.username}</h6>
                                            <div class="user-role-badge">${lectureComment.getUserType()}</div>
                                        </div>
                                        <form action="${pageContext.request.contextPath}/comments/delete/${lectureComment.id}"
                                              method="POST" style="display: inline;"
                                              onsubmit="return confirm('Are you sure you want to delete this comment?');">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                            <input type="hidden" name="returnUrl" value="/comments/history/all"/>
                                            <button type="submit" class="btn p-0 delete-icon" title="Delete comment">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                    <p>${lectureComment.content}</p>
                                    <c:if test="${not empty commentLectureInfo[lectureComment.id]}">
                                        <div class="lecture-info">
                                            <small class="badge bg-light text-dark">
                                                From Course Year: ${commentLectureInfo[lectureComment.id]['year']} -
                                                Week: ${commentLectureInfo[lectureComment.id]['week']}
                                            </small>
                                        </div>
                                    </c:if>
                                    <small class="text-muted">
                                        <fmt:parseDate value="${lectureComment.commentDate}"
                                                       pattern="yyyy-MM-dd'T'HH:mm"
                                                       var="parsedDate" type="both"/>
                                        <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd HH:mm"/>
                                    </small>
                                </div>
                            </div>
                        </c:forEach>

                        <c:if test="${empty lectureComments}">
                            <div class="list-group-item text-muted">No comment record</div>
                        </c:if>
                    </div>

                    <c:if test="${fn:length(lectureComments) > 8}">
                        <div class="d-flex justify-content-between mt-3">
                            <form action="${pageContext.request.contextPath}/comments/history/all" method="POST"
                                  style="display: inline;">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <input type="hidden" name="lecturePage" value="${lectureCurrentPage - 1}"/>
                                <!-- Preserve other pagination states -->
                                <input type="hidden" name="page" value="${currentPage}"/>
                                <input type="hidden" name="pollPage" value="${pollCurrentPage}"/>
                                <button type="submit" class="btn btn-sm btn-secondary"
                                    ${lectureCurrentPage <= 1 ? 'disabled' : ''}>
                                    &laquo; Previous
                                </button>
                            </form>

                            <span class="align-self-center">
                        Page ${lectureCurrentPage} of ${Math.ceil(fn:length(lectureComments) / 8)}
                    </span>

                            <form action="${pageContext.request.contextPath}/comments/history/all" method="POST"
                                  style="display: inline;">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <input type="hidden" name="lecturePage" value="${lectureCurrentPage + 1}"/>
                                <!-- Preserve other pagination states -->
                                <input type="hidden" name="page" value="${currentPage}"/>
                                <input type="hidden" name="pollPage" value="${pollCurrentPage}"/>
                                <button type="submit" class="btn btn-sm btn-secondary"
                                    ${lectureEndIndex >= fn:length(lectureComments) - 1 ? 'disabled' : ''}>
                                    Next &raquo;
                                </button>
                            </form>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <h5>View By User <span class="badge bg-secondary rounded-pill">
                        ${fn:length(userEntries)}
                    </span></h5>
                    <div class="list-group">
                        <c:set var="currentPage" value="${currentPage != null ? currentPage : 1}"/>
                        <c:set var="startIndex" value="${(currentPage - 1) * 8}"/>
                        <c:set var="endIndex" value="${startIndex + 7}"/>

                        <c:forEach items="${userEntries}" var="userEntry" begin="${startIndex}" end="${endIndex}">
                            <a href="${pageContext.request.contextPath}/comments/history/user/${userEntry.id}"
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

                        <c:if test="${fn:length(userEntries) > 8}">
                            <div class="d-flex justify-content-between mt-3">
                                <form action="${pageContext.request.contextPath}/comments/history/all" method="POST"
                                      style="display: inline;">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <input type="hidden" name="page" value="${currentPage - 1}">
                                    <!-- Preserve other pagination states -->
                                    <input type="hidden" name="lecturePage" value="${lectureCurrentPage}"/>
                                    <input type="hidden" name="pollPage" value="${pollCurrentPage}"/>
                                    <button type="submit"
                                            class="btn btn-sm btn-secondary" ${currentPage <= 1 ? 'disabled' : ''}>
                                        &laquo; Previous
                                    </button>
                                </form>

                                <span class="align-self-center">
            Page ${currentPage} of ${Math.ceil(fn:length(userEntries) / 8)}
        </span>

                                <form action="${pageContext.request.contextPath}/comments/history/all" method="POST"
                                      style="display: inline;">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <input type="hidden" name="page" value="${currentPage + 1}">
                                    <!-- Preserve other pagination states -->
                                    <input type="hidden" name="lecturePage" value="${lectureCurrentPage}"/>
                                    <input type="hidden" name="pollPage" value="${pollCurrentPage}"/>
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


