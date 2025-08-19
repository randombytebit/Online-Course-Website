<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>403 Forbidden</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/stylesheets/defined-styles.css">
    <style>
        body, html {
            height: 100%;
        }
    </style>
</head>
<body class="d-flex justify-content-center align-items-center text-center bg-light">

<div>
    <h1 class="display-4 text-danger">403 Access Forbidden</h1>
    <h2 class="mt-3">“With great curiosity comes great... access denied.”</h2>
    <h4 class="text-muted">You are not allowed to access this page</h4>
    <a href="${pageContext.request.contextPath}/" class="btn" style="background-color: var(--primary); color: var(--on-primary) ">Go back to home</a>
</div>

</body>
</html>
