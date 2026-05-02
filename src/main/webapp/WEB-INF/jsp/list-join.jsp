<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Author Book Join Results</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h2>Author and Book Details (Custom Inner Join)</h2>
    <a href="/" class="btn btn-secondary mb-3">Home</a>
    <table class="table table-bordered table-striped">
        <thead>
        <tr>
            <th>Author Name</th>
            <th>Book Title</th>
            <th>Book ISBN</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="detail" items="${details}">
            <tr>
                <td>${detail.authorName}</td>
                <td>${detail.bookTitle}</td>
                <td>${detail.isbn}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
