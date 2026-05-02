<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Error</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="alert alert-danger">
        <h4>An Error Occurred</h4>
        <p>${errorMessage}</p>
    </div>
    <a href="/" class="btn btn-primary">Go to Home</a>
</div>
</body>
</html>
