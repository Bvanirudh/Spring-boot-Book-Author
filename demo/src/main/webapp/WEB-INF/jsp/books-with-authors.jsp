<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Books with Authors (JOIN Results)</title>
    <style>
        body { font-family: sans-serif; margin: 20px; }
        table { border-collapse: collapse; width: 100%; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #d1ecf1; color: #0c5460; }
        .nav { margin-bottom: 20px; }
        .nav a { margin-right: 15px; text-decoration: none; color: #007bff; font-weight: bold; }
        .nav a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <h2>Books with Author Details (JPQL JOIN)</h2>
    <div class="nav">
        <a href="/authors">Manage Authors</a>
        <a href="/books">Manage Books</a>
        <a href="/books-join">Books with Authors</a>
    </div>
    
    <table>
        <tr>
            <th>Book Title</th>
            <th>ISBN</th>
            <th>Genre</th>
            <th>Price</th>
            <th>Author Name</th>
            <th>Author Email</th>
        </tr>
        <c:forEach var="dto" items="${booksWithAuthors}">
            <tr>
                <td>${dto.title}</td>
                <td>${dto.isbn}</td>
                <td>${dto.genre}</td>
                <td>$${dto.price}</td>
                <td>${dto.authorName}</td>
                <td>${dto.authorEmail}</td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
