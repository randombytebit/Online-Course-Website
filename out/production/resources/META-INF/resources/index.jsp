<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CS50 - Course Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="stylesheets/index.css" rel="stylesheet">
</head>
<body>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: "General Sans";
        background-color: #f5f5f5;
    }

    /* Header Styles */
    header {
        display: flex;
        align-items: center;
        background-color: white;
        border-bottom: 1px solid #D9D9D9;
    }

    .notification-container .logo-sm:hover {
        background-color: #f0f0f0;
        border-radius: 8px;
    }

    .card-title {
        font-family: "General Sans Semibold";
        font-size: 20px;
    }

    .table td, .table th {
        padding: 12px 15px;
        border-bottom: 1px solid #f0f0f0;
    }
</style>



<jsp:include page="components/sidebar.jsp" />

<!-- Main Content -->
<div class="main-content">
    <button onclick="showModal()">Show modal</button>
    <h1 class="mb-4">Welcome, sign in to get started</h1>

    <div class="row">
        <!-- Lectures Section -->
        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Lectures</h5>
                    <div class="list-group">
                        <a href="#" class="list-group-item list-group-item-action">Week 0</a>
                        <a href="#" class="list-group-item list-group-item-action active">Week 1</a>
                        <a href="#" class="list-group-item list-group-item-action">Week 2</a>
                        <a href="#" class="list-group-item list-group-item-action">Week 3</a>
                        <a href="#" class="list-group-item list-group-item-action">Week 4</a>
                        <a href="#" class="list-group-item list-group-item-action">Week 5</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Course Material Section -->
        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Course material</h5>
                    <div class="list-group">
                        <a href="#" class="list-group-item list-group-item-action">
                            <i class="bi bi-file-pdf"></i> Lecture1-C.pdf
                        </a>
                        <a href="#" class="list-group-item list-group-item-action">
                            <i class="bi bi-file-pdf"></i> Tutorial1-C.pdf
                        </a>
                        <a href="#" class="list-group-item list-group-item-action">
                            <i class="bi bi-link"></i> Lecture 1 Recording (C) on YouTube
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Polls Section -->
        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">Polls</h5>
                    <div class="list-group">
                        <a href="#" class="list-group-item list-group-item-action">
                            <div>Date for the midterm</div>
                            <small class="text-muted">Open • Close in 7 day</small>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Include Modal Components -->
<jsp:include page="components/loginModal.jsp" />
<jsp:include page="components/registerModal.jsp" />

</body>

<script>
    // Your script code here
    function showModal() {
        showLoginModal()
    }
</script>

<!-- Ensure Bootstrap JS is included -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
