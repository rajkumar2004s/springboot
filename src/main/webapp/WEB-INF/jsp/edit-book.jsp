<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Edit Book</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h2>Edit Book</h2>
    <form:form action="/books/update/${book.id}" method="post" modelAttribute="book" cssClass="form">
        <div class="mb-3">
            <label class="form-label">Title:</label>
            <form:input path="title" cssClass="form-control" />
            <form:errors path="title" cssClass="text-danger" />
        </div>
        <div class="mb-3">
            <label class="form-label">ISBN:</label>
            <form:input path="isbn" cssClass="form-control" />
            <form:errors path="isbn" cssClass="text-danger" />
        </div>
        <div class="mb-3">
            <label class="form-label">Author:</label>
            <form:select path="author.id" cssClass="form-control">
                <form:option value="" label="-- Select Author --" />
                <form:options items="${authors}" itemValue="id" itemLabel="name" />
            </form:select>
        </div>
        <button type="submit" class="btn btn-primary">Update</button>
        <a href="/books" class="btn btn-secondary">Cancel</a>
    </form:form>
</div>
</body>
</html>
