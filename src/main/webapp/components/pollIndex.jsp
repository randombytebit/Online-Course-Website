<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">

<div class="content-container">
    <div class="title-div">
        <img src="${pageContext.request.contextPath}/images/ic_arrow_back.svg" alt="Back Button" id="img_navBt_back"
             onclick="history.back()">
        <h2>Available Polls</h2>
    </div>
    <div class="row">
        <div class="col">
            <div class="list-group">
                <c:forEach items="${polls}" var="poll">
                    <a href="<%=request.getContextPath()%>/poll/${poll.id}"
                       class="list-group-item list-group-item-action" onclick="checkIsAuthenticated()">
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
                                                        Closing soon • ${poll.remainingDays} day<c:if
                                                            test="${poll.remainingDays > 1}">s</c:if> left
                                                    </span>
                                        </c:when>
                                        <c:when test="${poll.remainingHours > 0}">
                                                    <span class="text-danger">
                                                        Closing very soon • ${poll.remainingHours} hour<c:if
                                                            test="${poll.remainingHours > 1}">s</c:if> left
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