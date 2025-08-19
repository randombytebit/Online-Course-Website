<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="../../stylesheets/voteHistoryView.css">
<link rel="stylesheet" href="../../stylesheets/poll.css">
    <title>Poll Page</title>
    <style>
        .poll-container h1,
        .poll-container h3,
        .poll-container p,
        .poll-container label,
        .poll-container input,
        .poll-container button {
            font-size: 1.2em;
            height:2em;
        }

        .poll-item {
            background-color: #f8f9fa;
            transition: all 0.3s ease;
        }

        .poll-item:hover {
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .progress {
            height: 20px;
            margin-bottom: 10px;
            border-radius: 4px;
            background-color: #e9ecef;
        }

        .progress-bar {
            background-color: #007bff;
            transition: width 0.6s ease;
        }

        .poll-results {
            margin-top: 20px;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 5px;
        }

        .comments {
            display: flex;
            flex-direction: column;
        }

        #comment-list {
            flex-grow: 1; /* Allow comment list to expand */
            overflow-y: auto; /* Scrollable if comments exceed available space */
            padding-right: 5px; /* Space between comments and the scroll bar */
            margin-bottom: 16px;
        }

        .comment-form {
            border-radius: 8px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
        }

        .comment-form textarea {
            width: 100%;
            resize: none;
            border: 1px solid #ccc;
            border-radius: 8px;
            padding: 6px 10px;
            font-size: 14px;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        .comment-content b {
            color: #000000;
            font-size: 14px;
            margin-bottom: 2px;
            font-weight: 600;
        }

        .comment-content p {
            font-size: 13px;
            margin: 0;
            line-height: 1.2;
        }

        #comment-input {
            margin-bottom: 8px;
        }

        #comment-list {
            flex-grow: 1;
            overflow-y: auto;
            padding-right: 5px;
            scrollbar-width: none; /* Firefox */
            -ms-overflow-style: none; /* IE & Edge */
        }
    </style>
<body>

<div class="content-container">

    <div class="title-div">
        <img src="${pageContext.request.contextPath}/images/ic_arrow_back.svg" alt="Back Button" id="img_navBt_back"
             onclick="history.back()">
        <h2>Poll Vote Activity</h2>
    </div>

    <div class="row">
        <div class="col-md-8">
            <div class="card">
                <div class="card-body poll-section">
                    <c:choose>
                        <%-- Display a single poll if pollInfo is available --%>
                        <c:when test="${not empty pollInfo}">
                            <div>
                                <h3>${pollInfo.title}</h3>
                                <p>${pollInfo.content}</p>

                                <form action="${pageContext.request.contextPath}/poll/vote" method="post">
                                    <input type="hidden" name="pollId" value="${pollInfo.id}"/>

                                    <c:if test="${not empty userVote}">
                                        <div class="alert alert-info mb-3">
                                            <i class="bi bi-info-circle"></i>
                                            You have already voted for this poll. You can change your vote until the
                                            poll expires.
                                        </div>
                                    </c:if>

                                    <label style="color: var(--primary)">
                                        <input class="form-check-input" type="radio" name="selectedOption"
                                               value="1" ${selectedOption == '1' ? 'checked' : ''} required/> ${pollInfo.option1}
                                    </label><br/>
                                    <label style="color: var(--primary)">
                                        <input class="form-check-input" type="radio" name="selectedOption"
                                               value="2" ${selectedOption == '2' ? 'checked' : ''}/> ${pollInfo.option2}
                                    </label><br/>
                                    <label style="color: var(--primary)">
                                        <input class="form-check-input" type="radio" name="selectedOption"
                                               value="3" ${selectedOption == '3' ? 'checked' : ''}/> ${pollInfo.option3}
                                    </label><br/>
                                    <label style="color: var(--primary)">
                                        <input class="form-check-input" type="radio" name="selectedOption"
                                               value="4" ${selectedOption == '4' ? 'checked' : ''}/> ${pollInfo.option4}
                                    </label><br/>


                                    <c:choose>
                                        <c:when test="${pollInfo.isOpen()}">
                                            <button type="submit" class="btn" style="background-color: var(--primary); color: var(--on-primary);">
                                                    ${not empty userVote ? 'Update Vote' : 'Vote'}
                                            </button>
                                            <c:if test="${not empty userVote}">
                                                <small class="text-muted d-block mt-1">
                                                    Last voted: <fmt:parseDate value="${userVote.pollTime}"
                                                                               pattern="yyyy-MM-dd'T'HH:mm"
                                                                               var="parsedVoteTime" type="both"/>
                                                    <fmt:formatDate value="${parsedVoteTime}"
                                                                    pattern="yyyy-MM-dd HH:mm"/>
                                                </small>
                                            </c:if>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="alert alert-warning mt-2">
                                                This poll has expired and is no longer accepting votes.
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </form>

                                <hr class="my-4">
                                <h4>Poll Results</h4>

                                <c:set var="resultA" value="${pollResults['A']}"/>
                                <c:set var="resultB" value="${pollResults['B']}"/>
                                <c:set var="resultC" value="${pollResults['C']}"/>
                                <c:set var="resultD" value="${pollResults['D']}"/>

                                <div class="poll-results">
                                    <p>Option A: ${optionNames['A']} - ${resultA.count} votes (${resultA.percentage}%)
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar"
                                             style="width: ${resultA.percentage}%"
                                             aria-valuenow="${resultA.percentage}"
                                             aria-valuemin="0"
                                             aria-valuemax="100"></div>
                                    </div>
                                    </p>
                                    <p>Option B: ${optionNames['B']} - ${resultB.count} votes (${resultB.percentage}%)
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar"
                                             style="width: ${resultB.percentage}%"
                                             aria-valuenow="${resultB.percentage}"
                                             aria-valuemin="0"
                                             aria-valuemax="100"></div>
                                    </div>
                                    </p>
                                    <p>Option C: ${optionNames['C']} - ${resultC.count} votes (${resultC.percentage}%)
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar"
                                             style="width: ${resultC.percentage}%"
                                             aria-valuenow="${resultC.percentage}"
                                             aria-valuemin="0"
                                             aria-valuemax="100"></div>
                                    </div>
                                    </p>
                                    <p>Option D: ${optionNames['D']} - ${resultD.count} votes (${resultD.percentage}%)
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar"
                                             style="width: ${resultD.percentage}%"
                                             aria-valuenow="${resultD.percentage}"
                                             aria-valuemin="0"
                                             aria-valuemax="100"></div>
                                    </div>
                                    </p>

                                    <strong>Total Votes: ${totalVotes}</strong>
                                    <p>Poll deadline: <fmt:parseDate value="${pollInfo.expireTime}"
                                                                     pattern="yyyy-MM-dd'T'HH:mm"
                                                                     var="parsedDate" type="both"/>
                                        <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd HH:mm"/></p>
                                </div>
                            </div>
                        </c:when>
                        <%-- Display list of polls if polls are available --%>
                        <c:when test="${not empty polls}">
                            <h2>Available Polls</h2>
                            <c:forEach var="poll" items="${polls}">
                                <div class="poll-item mb-4 p-3 border rounded">
                                    <h3>${poll.title}</h3>
                                    <p>${poll.content}</p>

                                    <form action="${pageContext.request.contextPath}/poll/vote" method="post">
                                        <input type="hidden" name="pollId" value="${poll.id}"/>
                                        <label><input class="form-check-input" type="radio" name="selectedOption"
                                                      value="1"
                                                      required/> ${poll.option1}</label><br/>
                                        <label><input class="form-check-input" type="radio" name="selectedOption"
                                                      value="2"/> ${poll.option2}</label><br/>
                                        <label><input class="form-check-input" type="radio" name="selectedOption"
                                                      value="3"/> ${poll.option3}</label><br/>
                                        <label><input class="form-check-input" type="radio" name="selectedOption"
                                                      value="4"/> ${poll.option4}</label><br/>
                                        <c:choose>
                                            <c:when test="${poll.isOpen()}">
                                                <button type="submit" class="btn btn-primary mt-2">Vote</button>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="alert alert-warning mt-2">
                                                    This poll has expired and is no longer accepting votes.
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </form>

                                    <c:set var="optionCounts" value="${pollOptionCounts[poll.id]}"/>

                                    <c:set var="totalVotes" value="0"/>
                                    <c:forEach var="count" items="${optionCounts.values()}">
                                        <c:set var="totalVotes" value="${totalVotes + count}"/>
                                    </c:forEach>

                                    <c:set var="count1" value="${optionCounts['1'] != null ? optionCounts['1'] : 0}"/>
                                    <c:set var="count2" value="${optionCounts['2'] != null ? optionCounts['2'] : 0}"/>
                                    <c:set var="count3" value="${optionCounts['3'] != null ? optionCounts['3'] : 0}"/>
                                    <c:set var="count4" value="${optionCounts['4'] != null ? optionCounts['4'] : 0}"/>

                                    <hr class="my-3">
                                    <h5>Current Results</h5>

                                    <p>Option 1: ${poll.option1} - ${count1} votes
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar"
                                             style="width: ${totalVotes > 0 ? (count1 * 100 / totalVotes) : 0}%"
                                             aria-valuenow="${totalVotes > 0 ? (count1 * 100 / totalVotes) : 0}"
                                             aria-valuemin="0"
                                             aria-valuemax="100"></div>
                                    </div>
                                    </p>
                                    <p>Option 2: ${poll.option2} - ${count2} votes
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar"
                                             style="width: ${totalVotes > 0 ? (count2 * 100 / totalVotes) : 0}%"
                                             aria-valuenow="${totalVotes > 0 ? (count2 * 100 / totalVotes) : 0}"
                                             aria-valuemin="0"
                                             aria-valuemax="100"></div>
                                    </div>
                                    </p>
                                    <p>Option 3: ${poll.option3} - ${count3} votes
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar"
                                             style="width: ${totalVotes > 0 ? (count3 * 100 / totalVotes) : 0}%"
                                             aria-valuenow="${totalVotes > 0 ? (count3 * 100 / totalVotes) : 0}"
                                             aria-valuemin="0"
                                             aria-valuemax="100"></div>
                                    </div>
                                    </p>
                                    <p>Option 4: ${poll.option4} - ${count4} votes
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar"
                                             style="width: ${totalVotes > 0 ? (count4 * 100 / totalVotes) : 0}%"
                                             aria-valuenow="${totalVotes > 0 ? (count4 * 100 / totalVotes) : 0}"
                                             aria-valuemin="0"
                                             aria-valuemax="100"></div>
                                    </div>
                                    </p>

                                    <strong>Total Votes: ${totalVotes}</strong>
                                </div>
                            </c:forEach>

                        </c:when>
                        <c:otherwise>
                            <p>No active polls available.</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <div class="comments">
                        <h5>Comments</h5>

                        <div id="comment-list" class="list-group">

                            <c:if test="${empty comments}">
                                <div class="list-group-item text-muted">No comments</div>
                            </c:if>

                            <c:set var="commentCurrentPage" value="${commentCurrentPage != null ? commentCurrentPage : 1}"/>
                            <c:set var="commentStartIndex" value="${(commentCurrentPage - 1) * 8}"/>
                            <c:set var="commentEndIndex" value="${commentStartIndex + 7}"/>

                            <c:forEach items="${comments}" var="comment" begin="${commentStartIndex}" end="${commentEndIndex}">
                                <div class="list-group-item list-group-item-action">
                                    <div style="display: flex; vertical-align: center">
                                        <h6 class="mb-1 fw-bold">${comment.username}</h6>
                                        <div class="user-role-badge">${comment.getUserType()}</div>
                                    </div>
                                    <c:choose>
                                        <c:when test="${comment.isDeleted}">
                                            <p style="font-style: italic">This comment is deleted.</p>
                                        </c:when>
                                        <c:otherwise>
                                            <p>${comment.content}</p>
                                            <small>
                                                <fmt:parseDate value="${comment.commentDate}"
                                                               pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate"
                                                               type="both"/>
                                                <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd HH:mm"/>
                                            </small>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </c:forEach>

                            <c:if test="${fn:length(comments) > 8}">
                                <div class="d-flex justify-content-between mt-3">
                                    <form action="${pageContext.request.contextPath}/poll/${pollInfo.id}" method="post" style="display: inline;">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        <input type="hidden" name="commentPage" value="${commentCurrentPage - 1}">
                                        <button type="submit" class="btn btn-sm btn-secondary" ${commentCurrentPage <= 1 ? 'disabled' : ''}>
                                            &laquo; Previous
                                        </button>
                                    </form>

                                    <span class="align-self-center">
                                        Page ${commentCurrentPage} of ${Math.ceil(fn:length(comments) / 8)}
                                    </span>

                                    <form action="${pageContext.request.contextPath}/poll/${pollInfo.id}" method="post" style="display: inline;">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        <input type="hidden" name="commentPage" value="${commentCurrentPage + 1}">
                                        <button type="submit" class="btn btn-sm btn-secondary" ${commentEndIndex >= fn:length(comments) - 1 ? 'disabled' : ''}>
                                            Next &raquo;
                                        </button>
                                    </form>
                                </div>
                            </c:if>
                        </div>

                        <form id="comment-form" class="comment-form"
                              action="${pageContext.request.contextPath}/poll/comment" method="post">
                            <h5>Reply</h5>
                            <textarea name="content" maxlength="255" placeholder="Write a comment..."
                                      id="comment-input" required></textarea>
                            <input type="hidden" name="pollId" value="${pollInfo.id}">
                            <button class="btn" type="submit" style="background-color: var(--primary)">Submit</button>
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                        </form>
                    </div>
                </div>
            </div>

        </div>
    </div>

</div>

