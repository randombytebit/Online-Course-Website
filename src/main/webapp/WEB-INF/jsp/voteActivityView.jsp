<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    pageContext.setAttribute("formatter", DateTimeFormatter.ofPattern("MMMM d, yyyy HH:mm"));
    pageContext.setAttribute("tableFormatter", DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
%>

    <title>Title</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/voteHistoryView.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">


<div class="content-container">

    <div class="title-div">
        <img src="${pageContext.request.contextPath}/images/ic_arrow_back.svg" alt="Back Button" id="img_navBt_back"
             onclick="history.back()">
        <h2>Poll</h2>
    </div>


    <div class="vote-his-view">
        <div class="vote-table-view">
            <p>Title</p>
            <h2 id="h2_voteTitle">${pollInfo.title}</h2>
            <div class="surfaceContainer table-container">
                <p class="title-text">History</p>
                <table class="table">
                    <thead>
                    <tr>
                        <th scope="col">Date / Time</th>
                        <th scope="col">Name</th>
                        <th scope="col">Username</th>
                        <th scope="col">Choice</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:set var="historyCurrentPage" value="${historyCurrentPage != null ? historyCurrentPage : 1}"/>
                    <c:set var="historyStartIndex" value="${(historyCurrentPage - 1) * 15}"/>
                    <c:set var="historyEndIndex" value="${historyStartIndex + 14}"/>

                    <c:forEach items="${pollHistEntry}" var="pollEntry" begin="${historyStartIndex}"
                               end="${historyEndIndex}">
                        <tr>
                            <td>${pollEntry.pollTime.format(tableFormatter)}</td>
                            <td>${pollEntry.user.personName}</td>
                            <td>${pollEntry.user.username}</td>
                            <td>${optionNames[pollEntry.pollOption]}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty pollHistEntry}">
                        <tr>
                            <td colspan="4" class="text-center text-muted">No record</td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>

                <c:if test="${fn:length(pollHistEntry) > 15}">
                    <div class="d-flex justify-content-between mt-3">
                        <form action="${pageContext.request.contextPath}/pollActivity/${pollInfo.id}" method="POST"
                              style="display: inline;">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                            <input type="hidden" name="historyPage" value="${historyCurrentPage - 1}">
                            <button type="submit"
                                    class="btn btn-sm btn-secondary" ${historyCurrentPage <= 1 ? 'disabled' : ''}>
                                &laquo; Previous
                            </button>
                        </form>

                        <span class="align-self-center">
                        Page ${historyCurrentPage} of ${Math.ceil(fn:length(pollHistEntry) / 15)}
                    </span>

                        <form action="${pageContext.request.contextPath}/pollActivity/${pollInfo.id}" method="POST"
                              style="display: inline;">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                            <input type="hidden" name="historyPage" value="${historyCurrentPage + 1}">
                            <button type="submit" class="btn btn-sm btn-secondary"
                                ${historyEndIndex >= fn:length(pollHistEntry) - 1 ? 'disabled' : ''}>
                                Next &raquo;
                            </button>
                        </form>
                    </div>
                </c:if>
            </div>
        </div>
        <div class="vote-metrics-view col-lg-4">
            <p class="title-text" style="text-align: end">Deadline</p>
            <h2 style="text-align: end" id="h2_poll_deadline_text">
                ${pollInfo.expireTime.format(formatter)}
            </h2>

            <c:set var="percentA" value="${pollResults['A'].percentage}" />
            <c:set var="percentB" value="${pollResults['B'].percentage}" />
            <c:set var="percentC" value="${pollResults['C'].percentage}" />
            <c:set var="percentD" value="${pollResults['D'].percentage}" />

            <c:choose>
                <c:when test="${percentA >= percentB and percentA >= percentC and percentA >= percentD}">
                    <c:set var="maxKey" value="A"/>
                </c:when>
                <c:when test="${percentB >= percentA and percentB >= percentC and percentB >= percentD}">
                    <c:set var="maxKey" value="B"/>
                </c:when>
                <c:when test="${percentC >= percentA and percentC >= percentB and percentC >= percentD}">
                    <c:set var="maxKey" value="C"/>
                </c:when>
                <c:otherwise>
                    <c:set var="maxKey" value="D"/>
                </c:otherwise>
            </c:choose>


            <div class="surfaceContainer vote-poll-chart-view">
                <p class="title-text">Poll Result</p>
                <div class="vote-poll-chart">

                    <div class="vote-result-bar ${maxKey == 'A' ? 'top' : ''}" id="vote-result-option1"
                         style="--fill-width: ${pollResults['A'].percentage}%">
                        <p class="p_option_name">${pollInfo.option1}</p>
                        <p class="p_option_percentage">${pollResults['A'].percentage}%</p>
                        <p class="p_option_votes">${pollResults['A'].count} votes</p>
                    </div>

                    <div class="vote-result-bar ${maxKey == 'B' ? 'top' : ''}" id="vote-result-option2"
                         style="--fill-width: ${pollResults['B'].percentage}%">
                        <p class="p_option_name">${pollInfo.option2}</p>
                        <p class="p_option_percentage">${pollResults['B'].percentage}%</p>
                        <p class="p_option_votes">${pollResults['B'].count} votes</p>
                    </div>

                    <div class="vote-result-bar ${maxKey == 'C' ? 'top' : ''}" id="vote-result-option3"
                         style="--fill-width: ${pollResults['C'].percentage}%">
                        <p class="p_option_name">${pollInfo.option3}</p>
                        <p class="p_option_percentage">${pollResults['C'].percentage}%</p>
                        <p class="p_option_votes">${pollResults['C'].count} votes</p>
                    </div>

                    <div class="vote-result-bar ${maxKey == 'D' ? 'top' : ''}" id="vote-result-option4"
                         style="--fill-width: ${pollResults['D'].percentage}%">
                        <p class="p_option_name">${pollInfo.option4}</p>
                        <p class="p_option_percentage">${pollResults['D'].percentage}%</p>
                        <p class="p_option_votes">${pollResults['D'].count} votes</p>
                    </div>

                    <p>${totalVotes} votes</p>

                </div>
            </div>

            <div class="surfaceContainer vote-poll-desc-content-view">
                <p class="title-text">Content</p>
                <div class="vote-poll-desc-content">
                    ${pollInfo.content}
                    <c:if test="${empty pollInfo.content}">
                        <p style="font-style: italic">This poll have no content description</p>
                    </c:if>
                </div>
            </div>

            <div class="surfaceContainer vote-poll-visibility-view">
                <p class="title-text">Visibility</p>
                <div class="vote-poll-visibility-content">
                    <c:choose>
                        <c:when test="${pollInfo.isVisibleToStudents}">
                            <img src="${pageContext.request.contextPath}/images/ic_eye_visible.svg"
                                 id="img_poll_visibility_icon">
                            <p id="p_poll_visibility_text">Currently visible and open to students</p>
                        </c:when>
                        <c:otherwise>
                            <img src="${pageContext.request.contextPath}/images/ic_eye_not_visible.svg"
                                 id="img_poll_visibility_icon">
                            <p id="p_poll_visibility_text">Currently not visible to students</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>
