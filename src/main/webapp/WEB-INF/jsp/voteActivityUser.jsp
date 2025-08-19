<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    pageContext.setAttribute("formatter", DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
%>

    <title>Title</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/voteHistoryView.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">


<div class="content-container">

    <div class="title-div">
        <img src="${pageContext.request.contextPath}/images/ic_arrow_back.svg" alt="Back Button" id="img_navBt_back" onclick="history.back()">
        <h2>User Poll Vote History</h2>
    </div>
    <div class="row">

        <div class="col-md-8 col-lg-8">
            <div class="list-group">
                <c:forEach items="${userPolls}" var="userPoll">
                    <form id="lecture-select">
                        <input type="hidden" name="lectureId" value="${lecture.id}">
                        <button type="submit" class="list-group-item list-group-item-action">
                            <div>
                                <p>${userPoll.title}</p>
                                <p>
                                    Voted:
                                    <c:forEach items="${pollHistEntry}" var="entry">
                                        <c:if test="${entry.poll.id eq userPoll.id}">
                                            ${pollOptionsMap[userPoll.id][entry.pollOption]}
                                        </c:if>
                                    </c:forEach>
                                </p>
                                <small class="text-muted">
                                    <c:choose>
                                        <c:when test="${!userPoll.open}">
                                            Closed
                                        </c:when>
                                        <c:otherwise>
                                            <c:choose>
                                                <c:when test="${userPoll.remainingDays > 7}">
                                                    Closes in ${userPoll.remainingDays} days
                                                </c:when>
                                                <c:when test="${userPoll.remainingDays > 0}">
                                                    <span class="text-warning">
                                                        Closing soon • ${userPoll.remainingDays} day<c:if
                                                            test="${userPoll.remainingDays > 1}">s</c:if> left
                                                    </span>
                                                </c:when>
                                                <c:when test="${userPoll.remainingHours > 0}">
                                                    <span class="text-danger">
                                                        Closing very soon • ${userPoll.remainingHours} hour<c:if
                                                            test="${userPoll.remainingHours > 1}">s</c:if> left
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
                            </div>
                        </button>
                    </form>
                </c:forEach>
                <c:if test="${empty userPolls}">
                    <div class="list-group-item text-muted">No voted Polls</div>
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
                <p>UserID : ${userID}</p>
            </div>
        </div>

    </div>

</div>
