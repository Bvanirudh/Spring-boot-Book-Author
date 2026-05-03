<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Author</title>
    <style>
        body { font-family: sans-serif; margin: 20px; }
        form { margin-top: 20px; border: 1px solid #ccc; padding: 20px; width: 300px; }
        div { margin-bottom: 10px; }
        label { display: inline-block; width: 80px; }
        input, textarea { width: 200px; }
        button { margin-top: 10px; }
    </style>
</head>
<body>
    <h2>Add New Author</h2>
    <a href="/authors">Back to Authors</a> | <a href="/books-join">Home</a>
    <form action="/authors/add" method="post">
        <div>
            <label>Name:</label>
            <input type="text" name="name" required />
        </div>
        <div>
            <label>Email:</label>
            <input type="email" name="email" required />
        </div>
        <div>
            <label>Bio:</label>
            <textarea name="bio" rows="3"></textarea>
        </div>
        <button type="submit">Add Author</button>
    </form>
</body>
</html>
