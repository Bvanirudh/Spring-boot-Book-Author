<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Book</title>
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
    <h2>Add New Book</h2>
    <a href="/books">Back to Books</a> | <a href="/books-join">Home</a>
    <form action="/books/add" method="post">
        <div>
            <label>Title:</label>
            <input type="text" name="title" required />
        </div>
        <div>
            <label>ISBN:</label>
            <input type="text" name="isbn" required />
        </div>
        <div>
            <label>Genre:</label>
            <input type="text" name="genre" />
        </div>
        <div>
            <label>Price:</label>
            <input type="number" step="0.01" name="price" />
        </div>
        <div>
            <label>Author:</label>
            <select name="author.id" required>
                <option value="">-- Select Author --</option>
                <c:forEach var="auth" items="${authors}">
                    <option value="${auth.id}">${auth.name}</option>
                </c:forEach>
            </select>
        </div>
        <button type="submit">Add Book</button>
    </form>
</body>
</html>
