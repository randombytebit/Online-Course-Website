<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    pageContext.setAttribute("formatter", DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
%>
    <title>User Comment History</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/voteHistoryView.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/comment.css">

<div class="content-container">

    <div class="title-div">
        <img src="${pageContext.request.contextPath}/images/ic_arrow_back.svg" alt="Back Button" id="img_navBt_back" onclick="history.back()">
        <h2>Comment History</h2>
    </div>
    <div class="row">
        <div class="col-md-4">
            <h3>Lecture Comments <span class="badge bg-secondary rounded-pill">
                ${fn:length(lectureComments)}
            </span></h3>
            <div class="list-group">
                <c:set var="lectureCurrentPage" value="${lectureCurrentPage != null ? lectureCurrentPage : 1}"/>
                <c:set var="lectureStartIndex" value="${(lectureCurrentPage - 1) * 8}"/>
                <c:set var="lectureEndIndex" value="${lectureStartIndex + 7}"/>
                
                <c:forEach items="${lectureComments}" var="comment" begin="${lectureStartIndex}" end="${lectureEndIndex}">
                    <div class="list-group-item">
                        <div class="comment-header">
                            <div class="comment-content">
                                <p>${comment.content}</p>
                                <c:if test="${not empty commentLectureInfo[comment.id]}">
                                    <span class="badge bg-light text-dark">
                                        Course Year: ${commentLectureInfo[comment.id]['year']} -
                                        Week: ${commentLectureInfo[comment.id]['week']}
                                    </span>
                                </c:if>
                                <br>
                                <small class="text-muted">
                                    Commented at:
                                    <fmt:parseDate value="${comment.commentDate}"
                                                   pattern="yyyy-MM-dd'T'HH:mm"
                                                   var="parsedDate" type="both"/>
                                    <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd HH:mm"/>
                                </small>
                            </div>
                            <form action="${pageContext.request.contextPath}/comments/delete/${comment.id}" method="POST" style="display: inline;" onsubmit="return confirm('Are you sure you want to delete this comment?');">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <input type="hidden" name="returnUrl" value="/comments/history/user/${userInfo.get().id}"/>
                                <button type="submit" class="btn p-0 delete-icon" title="Delete comment">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty lectureComments}">
                    <div class="list-group-item text-muted">No lecture comments</div>
                </c:if>
                
                <c:if test="${fn:length(lectureComments) > 8}">
                    <div class="d-flex justify-content-between mt-3">
                        <form action="${pageContext.request.contextPath}/comments/history/user/${userInfo.get().id}" method="post" style="display: inline;">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                            <input type="hidden" name="lectureCurrentPage" value="${lectureCurrentPage - 1}">
                            <button type="submit" class="btn btn-sm btn-secondary" ${lectureCurrentPage <= 1 ? 'disabled' : ''}>
                                &laquo; Previous
                            </button>
                        </form>

                        <span class="align-self-center">
                            Page ${lectureCurrentPage} of ${Math.ceil(fn:length(lectureComments) / 8)}
                        </span>

                        <form action="${pageContext.request.contextPath}/comments/history/user/${userInfo.get().id}" method="post" style="display: inline;">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                            <input type="hidden" name="lectureCurrentPage" value="${lectureCurrentPage + 1}">
                            <button type="submit" class="btn btn-sm btn-secondary" ${lectureEndIndex >= fn:length(lectureComments) - 1 ? 'disabled' : ''}>
                                Next &raquo;
                            </button>
                        </form>
                    </div>
                </c:if>
            </div>
        </div>

        <div class="col-md-4">
            <h3>Poll Comments <span class="badge bg-secondary rounded-pill">
                ${fn:length(pollComments)}
            </span></h3>
            <div class="list-group">
                <c:set var="pollCurrentPage" value="${pollCurrentPage != null ? pollCurrentPage : 1}"/>
                <c:set var="pollStartIndex" value="${(pollCurrentPage - 1) * 8}"/>
                <c:set var="pollEndIndex" value="${pollStartIndex + 7}"/>
                
                <c:forEach items="${pollComments}" var="comment" begin="${pollStartIndex}" end="${pollEndIndex}">
                    <div class="list-group-item">
                        <div class="comment-header">
                            <div class="comment-content">
                                <p>${comment.content}</p>
                                <c:if test="${not empty commentPollInfo[comment.id]}">
                                    <span class="badge bg-light text-dark">
                                        Poll: ${commentPollInfo[comment.id]}
                                    </span>
                                </c:if>
                                <br>
                                <small class="text-muted">
                                    Commented at:
                                    <fmt:parseDate value="${comment.commentDate}"
                                                   pattern="yyyy-MM-dd'T'HH:mm"
                                                   var="parsedDate" type="both"/>
                                    <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd HH:mm"/>
                                </small>
                            </div>
                            <form action="${pageContext.request.contextPath}/comments/delete/${comment.id}" method="POST" style="display: inline;" onsubmit="return confirm('Are you sure you want to delete this comment?');">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <input type="hidden" name="returnUrl" value="/comments/history/user/${userInfo.get().id}"/>
                                <button type="submit" class="btn p-0 delete-icon" title="Delete comment">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty pollComments}">
                    <div class="list-group-item text-muted">No poll comments</div>
                </c:if>
                
                <c:if test="${fn:length(pollComments) > 8}">
                    <div class="d-flex justify-content-between mt-3">
                        <form action="${pageContext.request.contextPath}/comments/history/user/${userInfo.get().id}" method="post" style="display: inline;">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                            <input type="hidden" name="pollCurrentPage" value="${pollCurrentPage - 1}">
                            <button type="submit" class="btn btn-sm btn-secondary" ${pollCurrentPage <= 1 ? 'disabled' : ''}>
                                &laquo; Previous
                            </button>
                        </form>

                        <span class="align-self-center">
                            Page ${pollCurrentPage} of ${Math.ceil(fn:length(pollComments) / 8)}
                        </span>

                        <form action="${pageContext.request.contextPath}/comments/history/user/${userInfo.get().id}" method="post" style="display: inline;">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                            <input type="hidden" name="pollCurrentPage" value="${pollCurrentPage + 1}">
                            <button type="submit" class="btn btn-sm btn-secondary" ${pollEndIndex >= fn:length(pollComments) - 1 ? 'disabled' : ''}>
                                Next &raquo;
                            </button>
                        </form>
                    </div>
                </c:if>
            </div>
        </div>

        <div class="col-md-4 col-lg-4">
            <div class="card" style="padding: 16px; border-radius: 8px">
                <c:choose>
                    <c:when test="${userInfo.present}">
                        <h3>${userInfo.get().personName} (${userInfo.get().username})</h3>
                        <p>${userInfo.get().userType}</p>
                        <p>${userInfo.get().email}</p>
                    </c:when>
                    <c:otherwise>
                        <h3>User Not Found</h3>
                    </c:otherwise>
                </c:choose>
                <p>UserID : ${userInfo.get().id}</p>
            </div>
        </div>
    </div>

</div>
