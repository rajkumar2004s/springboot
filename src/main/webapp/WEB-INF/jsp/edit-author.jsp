<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<html>
<head>
    <title>Edit Author</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h2>Edit Author</h2>
    <form:form action="/authors/update/${author.id}" method="post" modelAttribute="author" cssClass="form">
        <div class="mb-3">
            <label class="form-label">Name:</label>
            <form:input path="name" cssClass="form-control" />
            <form:errors path="name" cssClass="text-danger" />
        </div>
        <div class="mb-3">
            <label class="form-label">Email:</label>
            <form:input path="email" cssClass="form-control" />
            <form:errors path="email" cssClass="text-danger" />
        </div>
        <button type="submit" class="btn btn-primary">Update</button>
        <a href="/authors" class="btn btn-secondary">Cancel</a>
    </form:form>
</div>
</body>
</html>
