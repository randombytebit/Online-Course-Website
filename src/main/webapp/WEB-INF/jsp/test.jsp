<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
    /* Modal Styles */
    .modal {
        display: none;
        position: fixed;
        left: 0;
        top: 0;
        width: 100%;
        height: 100%;
        overflow: auto;
        background-color: rgba(0,0,0,0.4);
        z-index: 1000;
    }

    .modal-content {
        background-color: #fefefe;
        margin: 15% auto; /* 15% from the top and centered */
        padding: 20px;
        border: 1px solid #888;
        width: 80%; /* Could be more or less, depending on screen size */
        border-radius: 8px; /* Rounded corners */
    }

    .close {
        color: #aaa;
        float: right;
        font-size: 28px;
        font-weight: bold;
    }

    .close:hover,
    .close:focus {
        color: black;
        text-decoration: none;
        cursor: pointer;
    }

    .upload-area {
        border: 2px dashed #ccc;
        border-radius: 8px;
        padding: 20px;
        text-align: center;
        margin: 10px 0;
    }

    .upload-area p {
        margin: 5px 0;
    }

    .btn {
        background-color: #007bff; /* Bootstrap primary color */
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 5px;
        cursor: pointer;
    }

    .btn:hover {
        background-color: #0056b3; /* Darker shade on hover */
    }
</style>
<div id="addMaterialModal" class="modal" style="display:none;">
    <div class="modal-content">
        <span class="close" onclick="closeAddMaterialModal()">&times;</span>
        <h2>Add Course Material</h2>

        <form action="${pageContext.request.contextPath}/course-materials/upload" method="post" enctype="multipart/form-data">
            <label for="weekSelect">Select week:</label>
            <select id="weekSelect" name="week" required>
                <c:forEach items="${lectures}" var="lecture">
                    <option value="Week ${lecture.week}">Week ${lecture.week}</option>
                </c:forEach>
                <c:if test="${empty lectures}">
                    <option value="" disabled>No lectures available</option>
                </c:if>
            </select>

            <div class="upload-area" id="uploadArea">
                <p>Choose a file or drag & drop it here</p>
                <p>JPEG, PNG, PDF, and MP4 formats, up to 50MB</p>
                <input type="file" name="file" id="file" required style="display: none;" onchange="updateFileSelection()">
                <button type="button" class="btn" onclick="document.getElementById('file').click();">Browse Files</button>
                <div id="selectedFileInfo" style="display: none; margin-top: 10px;">
                    <div class="alert alert-info">
                        <strong>Selected file:</strong> <span id="selectedFileName"></span>
                        <button type="button" class="btn-close" aria-label="Close" onclick="clearFileSelection()" style="float: right;"></button>
                    </div>
                </div>
            </div>

            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button type="submit" class="btn">Upload</button>
        </form>
    </div>
</div>

<script>
    function openAddMaterialModal() {
        document.getElementById("addMaterialModal").style.display = "block";
    }

    function closeAddMaterialModal() {
        document.getElementById("addMaterialModal").style.display = "none";
    }

    // Close the modal if the user clicks anywhere outside of it
    window.onclick = function(event) {
        var modal = document.getElementById("addMaterialModal");
        if (event.target == modal) {
            closeAddMaterialModal();
        }
    }

    // Drag and drop functionality
    const uploadArea = document.getElementById('uploadArea');
    uploadArea.addEventListener('dragover', (event) => {
        event.preventDefault();
        uploadArea.style.borderColor = '#007bff';
    });

    uploadArea.addEventListener('dragleave', () => {
        uploadArea.style.borderColor = '#ccc';
    });

    uploadArea.addEventListener('drop', (event) => {
        event.preventDefault();
        uploadArea.style.borderColor = '#ccc';
        const files = event.dataTransfer.files;
        if (files.length > 0) {
            document.getElementById('file').files = files; // Set the file input to the dropped files
            updateFileSelection();
        }
    });
    
    // Function to update file selection display
    function updateFileSelection() {
        const fileInput = document.getElementById('file');
        const selectedFileInfo = document.getElementById('selectedFileInfo');
        const selectedFileName = document.getElementById('selectedFileName');
        
        if (fileInput.files.length > 0) {
            const file = fileInput.files[0];
            selectedFileName.textContent = file.name + ' (' + formatFileSize(file.size) + ')';
            selectedFileInfo.style.display = 'block';
        } else {
            selectedFileInfo.style.display = 'none';
        }
    }
    
    // Function to clear file selection
    function clearFileSelection() {
        const fileInput = document.getElementById('file');
        fileInput.value = '';
        document.getElementById('selectedFileInfo').style.display = 'none';
    }
    
    // Function to format file size
    function formatFileSize(bytes) {
        if (bytes === 0) return '0 Bytes';
        const k = 1024;
        const sizes = ['Bytes', 'KB', 'MB', 'GB'];
        const i = Math.floor(Math.log(bytes) / Math.log(k));
        return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
    }
</script>

