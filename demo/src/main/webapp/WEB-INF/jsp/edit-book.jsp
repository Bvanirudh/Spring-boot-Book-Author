<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Book</title>
    <style>
        body { font-family: sans-serif; margin: 20px; }
        form { margin-top: 20px; border: 1px solid #ccc; padding: 20px; width: 300px; }
        div { margin-bottom: 10px; }
        label { display: inline-block; width: 80px; }
        input, select { width: 208px; }
        button { margin-top: 10px; }
    </style>
</head>
<body>
    <h2>Edit Book</h2>
    <a href="/books">Back to Books</a>
    <form action="/books/update/${book.id}" method="post">
        <div>
            <label>Title:</label>
            <input type="text" name="title" value="${book.title}" required />
        </div>
        <div>
            <label>ISBN:</label>
            <input type="text" name="isbn" value="${book.isbn}" required />
        </div>
        <div>
            <label>Genre:</label>
            <input type="text" name="genre" value="${book.genre}" />
        </div>
        <div>
            <label>Price:</label>
            <input type="number" step="0.01" name="price" value="${book.price}" />
        </div>
        <div>
            <label>Author:</label>
            <select name="author.id" required>
                <option value="">-- Select Author --</option>
                <c:forEach var="auth" items="${authors}">
                    <option value="${auth.id}" <c:if test="${auth.id == book.author.id}">selected</c:if>>${auth.name}</option>
                </c:forEach>
            </select>
        </div>
        <button type="submit">Update Book</button>
    </form>
</body>
</html>
