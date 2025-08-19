<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<meta charset="UTF-8">
<title>Course Material</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
<style>

    .lecture-box a {
        text-decoration: none;
        color: inherit;
        display: flex;
        align-items: center;
        gap: 10px;
        width: 100%;
        height: 100%;
        padding: 0 12px;
    }

    .lecture-box:hover {
        background-color: #027A90;
        color: #FFFFFF;
    }

    .lecture-box:hover span {
        color: #FFFFFF;
    }

    .lecture-box a {
        text-decoration: none;
        color: inherit;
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

    #materials-list {
        overflow-y: scroll;
        scrollbar-width: none;
    }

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

<script>
    function handleSearch(event) {
        event.preventDefault();
        const query = document.getElementById("searchInput").value.trim();
        if (query) {
            alert(`Searching for: ${query}`);
        } else {
            alert("Please enter a search query!");
        }
    }

    function loadLectureMaterials() {
        fetch('/materials/api/filter/lecture')
            .then(response => response.json())
            .then(data => {
                const container = document.getElementById('materials-list');
                container.innerHTML = '';

                data.forEach((item, index) => {
                    const fileUrl = '/materials/files/' + item.materialName + item.materialType;

                    const box = document.createElement('div');
                    box.className = 'lecture-box';

                    if (index === 0) box.classList.add('first');
                    if (index === data.length - 1) box.classList.add('last');

                    const link = document.createElement('a');
                    link.href = fileUrl;
                    link.target = '_blank';
                    link.style.display = 'flex';
                    link.style.alignItems = 'center';
                    link.style.gap = '10px';
                    link.style.width = '100%';
                    link.style.height = '100%';
                    link.style.padding = '0 12px';

                    const img = document.createElement('img');
                    img.src = '/images/pdf_file.png';
                    img.alt = 'PDF';
                    img.width = 20;
                    img.height = 20;
                    img.dataset.defaultSrc = '/images/pdf_file.png';
                    img.dataset.hoverSrc = '/images/pdf_white.png';

                    const text = document.createElement('span');
                    text.textContent = item.materialName;

                    link.appendChild(img);
                    link.appendChild(text);
                    box.appendChild(link);
                    container.appendChild(box);

                    box.addEventListener('mouseenter', () => {
                        box.style.backgroundColor = '#027A90';
                        text.style.color = '#FFFFFF';
                        img.src = img.dataset.hoverSrc;
                    });

                    box.addEventListener('mouseleave', () => {
                        box.style.backgroundColor = '#FFFFFF';
                        text.style.color = '#343A40';
                        img.src = img.dataset.defaultSrc;
                    });
                });
            })
            .catch(error => {
                console.error(' Fetch error:', error);
            });
    }


    function loadTutorialMaterials() {
        fetch('/materials/api/filter/tutorial')
            .then(response => response.json())
            .then(data => {
                const container = document.getElementById('materials-list');
                container.innerHTML = '';

                data.forEach((item, index) => {
                    const fileUrl = '/materials/files/' + item.materialName + item.materialType;

                    const box = document.createElement('div');
                    box.className = 'lecture-box';

                    if (index === 0) box.classList.add('first');
                    if (index === data.length - 1) box.classList.add('last');

                    const link = document.createElement('a');
                    link.href = fileUrl;
                    link.target = '_blank';
                    link.style.display = 'flex';
                    link.style.alignItems = 'center';
                    link.style.gap = '10px';
                    link.style.width = '100%';
                    link.style.height = '100%';
                    link.style.padding = '0 12px';

                    const img = document.createElement('img');
                    img.src = '/images/pdf_file.png';
                    img.alt = 'PDF';
                    img.width = 20;
                    img.height = 20;
                    img.dataset.defaultSrc = '/images/pdf_file.png';
                    img.dataset.hoverSrc = '/images/pdf_white.png';

                    const text = document.createElement('span');
                    text.textContent = item.materialName;

                    link.appendChild(img);
                    link.appendChild(text);
                    box.appendChild(link);
                    container.appendChild(box);

                    box.addEventListener('mouseenter', () => {
                        box.style.backgroundColor = '#027A90';
                        text.style.color = '#FFFFFF';
                        img.src = img.dataset.hoverSrc;
                    });

                    box.addEventListener('mouseleave', () => {
                        box.style.backgroundColor = '#FFFFFF';
                        text.style.color = '#343A40';
                        img.src = img.dataset.defaultSrc;
                    });
                });
            })
            .catch(error => {
                console.error(' Fetch error:', error);
            });
    }

    function loadReferenceMaterials() {
        fetch('/materials/api/filter/reference')
            .then(response => response.json())
            .then(data => {
                const container = document.getElementById('materials-list');
                container.innerHTML = '';

                data.forEach((item, index) => {
                    const fileUrl = '/materials/files/' + item.materialName + item.materialType;

                    const box = document.createElement('div');
                    box.className = 'lecture-box';

                    if (index === 0) box.classList.add('first');
                    if (index === data.length - 1) box.classList.add('last');

                    const link = document.createElement('a');
                    link.href = fileUrl;
                    link.target = '_blank';
                    link.style.display = 'flex';
                    link.style.alignItems = 'center';
                    link.style.gap = '10px';
                    link.style.width = '100%';
                    link.style.height = '100%';
                    link.style.padding = '0 12px';

                    const img = document.createElement('img');
                    img.src = '/images/pdf_file.png';
                    img.alt = 'PDF';
                    img.width = 20;
                    img.height = 20;
                    img.dataset.defaultSrc = '/images/pdf_file.png';
                    img.dataset.hoverSrc = '/images/pdf_white.png';

                    const text = document.createElement('span');
                    text.textContent = item.materialName;

                    link.appendChild(img);
                    link.appendChild(text);
                    box.appendChild(link);
                    container.appendChild(box);

                    box.addEventListener('mouseenter', () => {
                        box.style.backgroundColor = '#027A90';
                        text.style.color = '#FFFFFF';
                        img.src = img.dataset.hoverSrc;
                    });

                    box.addEventListener('mouseleave', () => {
                        box.style.backgroundColor = '#FFFFFF';
                        text.style.color = '#343A40';
                        img.src = img.dataset.defaultSrc;
                    });
                });
            })
            .catch(error => {
                console.error(' Fetch error:', error);
            });
    }

    function loadRecordingMaterials() {
        fetch('/materials/api/filter/recording')
            .then(response => response.json())
            .then(data => {
                const container = document.getElementById('materials-list');
                container.innerHTML = '';

                const passcodeDiv = document.createElement('div');
                passcodeDiv.innerHTML = `
                        <strong>Class recordings (passcode: <code>wadd2025!</code>)</strong><br/>
                        Only Tutorial 1: <code>s=ga=62M</code>
                        <hr/>
                    `;
                passcodeDiv.style.backgroundColor = '#fff3cd';
                passcodeDiv.style.borderLeft = '5px solid #ffeeba';
                passcodeDiv.style.padding = '10px';
                passcodeDiv.style.marginBottom = '12px';
                container.appendChild(passcodeDiv);

                data.forEach((item, index) => {
                    const fileUrl = item.materialType === 'url'
                        ? item.materialUrl
                        : '/materials/files/' + item.materialName + item.materialType;


                    const box = document.createElement('div');
                    box.className = 'lecture-box';

                    if (index === 0) box.classList.add('first');
                    if (index === data.length - 1) box.classList.add('last');

                    const link = document.createElement('a');
                    link.href = fileUrl;
                    link.target = '_blank';
                    link.style.display = 'flex';
                    link.style.alignItems = 'center';
                    link.style.gap = '10px';
                    link.style.width = '100%';
                    link.style.height = '100%';
                    link.style.padding = '0 12px';

                    const img = document.createElement('img');
                    img.src = '/images/link.png';
                    img.alt = 'PDF';
                    img.width = 20;
                    img.height = 20;
                    img.dataset.defaultSrc = '/images/link.png';
                    img.dataset.hoverSrc = '/images/link_white.png';

                    const text = document.createElement('span');
                    text.textContent = item.materialName;

                    link.appendChild(img);
                    link.appendChild(text);
                    box.appendChild(link);
                    container.appendChild(box);

                    box.addEventListener('mouseenter', () => {
                        box.style.backgroundColor = '#027A90';
                        text.style.color = '#FFFFFF';
                        img.src = img.dataset.hoverSrc;
                    });

                    box.addEventListener('mouseleave', () => {
                        box.style.backgroundColor = '#FFFFFF';
                        text.style.color = '#343A40';
                        img.src = img.dataset.defaultSrc;
                    });
                });
            })
            .catch(error => {
                console.error(' Fetch error:', error);
            });
    }

    // Confirmation dialog for delete material
    function confirmDelete() {
        return confirm('Are you sure you want to delete this material? This action cannot be undone.');
    }
    
    // Confirmation dialog for delete lecture
    function confirmDeleteLecture() {
        return confirm('Are you sure you want to delete this lecture week? This will also delete all materials associated with this week. This action cannot be undone.');
    }
    
    // Function to open add lecture modal
    function openAddLectureModal() {
        document.getElementById("addLectureModal").style.display = "block";
    }
    
    // Function to close add lecture modal
    function closeAddLectureModal() {
        document.getElementById("addLectureModal").style.display = "none";
    }
</script>


<%
    pageContext.setAttribute("formatter", DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
%>
<title>Title</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/voteHistoryView.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">


<div class="content-container">

    <h2 class="course-title">Course Materials</h2>

    <!-- Frame starts here -->
    <div class="row">

        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <h5 class="card-title mb-0">Lectures</h5>
                        <c:if test="${sessionScope.userType eq 'teacher'}">
                            <button class="btn btn-sm btn-primary" onclick="openAddLectureModal()">
                                <i class="bi bi-plus"></i> Add Week
                            </button>
                        </c:if>
                    </div>
                    <div class="list-group">
                        <c:forEach items="${lectures}" var="lecture">
                            <div class="d-flex align-items-center mb-1">
                                <form id="lecture-select"
                                      action="${pageContext.request.contextPath}/course-materials/select-lecture"
                                      method="post" style="flex-grow: 1;">
                                    <input type="hidden" name="lectureId" value="${lecture.id}">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <button type="submit"
                                            class="list-group-item list-group-item-action
                                            ${lecture.id eq currentLecture.id ? 'active' : ''}">
                                        Week ${lecture.week}
                                    </button>
                                </form>
                                <c:if test="${sessionScope.userType eq 'teacher'}">
                                    <form action="${pageContext.request.contextPath}/course-materials/delete-lecture/${lecture.id}"
                                          method="post" style="margin-left: 5px;" onsubmit="return confirmDeleteLecture()">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        <button type="submit" class="btn btn-sm btn-danger">
                                            <i class="bi bi-trash"></i>
                                        </button>
                                    </form>
                                </c:if>
                            </div>
                        </c:forEach>
                        <c:if test="${empty lectures}">
                            <div class="list-group-item text-muted">No lectures available</div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>


        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <h5 class="card-title mb-0">Course Materials</h5>
                        <c:if test="${sessionScope.userType eq 'teacher'}">
                            <button class="btn btn-sm btn-primary" onclick="openAddMaterialModal()">
                                <i class="bi bi-plus"></i> Add
                            </button>
                        </c:if>
                    </div>
                    <div class="list-group">
                        <c:forEach items="${courseMaterials}" var="material">
                            <div class="d-flex align-items-center mb-1">
                                <form action="${pageContext.request.contextPath}/course-materials/material/${material.id}"
                                      method="post" style="margin: 0; flex-grow: 1;">
                                    <button type="submit"
                                            class="list-group-item list-group-item-action d-flex align-items-center w-100 text-start"
                                            onclick="return checkIsAuthenticated()">
                                        <i class="bi ${material.materialType eq 'pdf' ? 'bi-file-earmark-pdf' :
                        material.materialType eq 'docx' || material.materialType eq 'doc' ? 'bi-file-earmark-word' :
                        material.materialType eq 'pptx' || material.materialType eq 'ppt' ? 'bi-file-earmark-ppt' :
                        material.materialType eq 'xlsx' || material.materialType eq 'xls' || material.materialType eq 'csv' ? 'bi-file-earmark-excel' :
                        material.materialType eq 'zip' || material.materialType eq 'rar' || material.materialType eq '7z' ? 'bi-file-earmark-zip' :
                        material.materialType eq 'url' ? 'bi-link-45deg' :
                        material.materialType eq 'jpeg' || material.materialType eq 'jpg' || material.materialType eq 'png' || material.materialType eq 'gif' || material.materialType eq 'svg' ? 'bi-file-earmark-image' :
                        material.materialType eq 'txt' ? 'bi-file-earmark-text' :
                        material.materialType eq 'mp3' || material.materialType eq 'wav' || material.materialType eq 'ogg' ? 'bi-file-earmark-music' :
                        material.materialType eq 'mp4' || material.materialType eq 'mov' || material.materialType eq 'avi' ? 'bi-file-earmark-play' :
                        material.materialType eq 'js' || material.materialType eq 'html' || material.materialType eq 'css' || material.materialType eq 'java' || material.materialType eq 'py' ? 'bi-file-earmark-code' :
                        'bi-file-earmark'} me-2"></i>
                                            ${material.materialName}
                                    </button>
                                </form>
                                <c:if test="${sessionScope.userType eq 'teacher'}">
                                    <form action="${pageContext.request.contextPath}/course-materials/delete/${material.id}"
                                          method="post" style="margin-left: 5px;" onsubmit="return confirmDelete()">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        <button type="submit" class="btn btn-sm btn-danger">
                                            <i class="bi bi-trash"></i>
                                        </button>
                                    </form>
                                </c:if>
                            </div>
                        </c:forEach>
                        <c:if test="${empty courseMaterials}">
                            <div class="list-group-item text-muted">No materials available</div>
                        </c:if>
                    </div>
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

                            <c:set var="commentCurrentPage"
                                   value="${commentCurrentPage != null ? commentCurrentPage : 1}"/>
                            <c:set var="commentStartIndex" value="${(commentCurrentPage - 1) * 8}"/>
                            <c:set var="commentEndIndex" value="${commentStartIndex + 7}"/>

                            <c:forEach items="${comments}" var="comment" begin="${commentStartIndex}"
                                       end="${commentEndIndex}">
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
                                    <form action="${pageContext.request.contextPath}/course-materials/select-lecture"
                                          method="post" style="display: inline;">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        <input type="hidden" name="lectureId" value="${currentLecture.id}">
                                        <input type="hidden" name="commentPage" value="${commentCurrentPage - 1}">
                                        <button type="submit"
                                                class="btn btn-sm btn-secondary" ${commentCurrentPage <= 1 ? 'disabled' : ''}>
                                            &laquo; Previous
                                        </button>
                                    </form>

                                    <span class="align-self-center">
                                        Page ${commentCurrentPage} of ${Math.ceil(fn:length(comments) / 8)}
                                    </span>

                                    <form action="${pageContext.request.contextPath}/course-materials/select-lecture"
                                          method="post" style="display: inline;">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        <input type="hidden" name="lectureId" value="${currentLecture.id}">
                                        <input type="hidden" name="commentPage" value="${commentCurrentPage + 1}">
                                        <button type="submit"
                                                class="btn btn-sm btn-secondary" ${commentEndIndex >= fn:length(comments) - 1 ? 'disabled' : ''}>
                                            Next &raquo;
                                        </button>
                                    </form>
                                </div>
                            </c:if>
                        </div>

                        <form id="comment-form" class="comment-form"
                              action="${pageContext.request.contextPath}/course-materials/comment" method="post">
                            <h5>Reply</h5>
                            <textarea name="content" maxlength="255" placeholder="Write a comment..."
                                      id="comment-input" required></textarea>
                            <input type="hidden" name="lectureId" value="${currentLecture.id}">
                            <button class="btn btn-primary" type="submit">Submit</button>
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>

<jsp:include page="../../WEB-INF/jsp/test.jsp"/>

<!-- Modal for Adding Lecture Week -->
<div id="addLectureModal" class="modal" style="display:none;">
    <div class="modal-content">
        <span class="close" onclick="closeAddLectureModal()">&times;</span>
        <h2>Add Lecture Week</h2>

        <form action="${pageContext.request.contextPath}/course-materials/add-lecture" method="post">
            <div class="form-group mb-3">
                <label for="weekInput">Week Number:</label>
                <input type="text" id="weekInput" name="week" class="form-control" required pattern="[0-9]+" title="Please enter a valid week number">
                <small class="form-text text-muted">Enter the week number (e.g., 1, 2, 3, etc.)</small>
            </div>

            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button type="submit" class="btn btn-primary">Add Lecture Week</button>
        </form>
    </div>
</div>


