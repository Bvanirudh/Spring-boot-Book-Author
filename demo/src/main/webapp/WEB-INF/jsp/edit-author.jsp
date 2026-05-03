<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Author</title>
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
    <h2>Edit Author</h2>
    <a href="/authors">Back to Authors</a>
    <form action="/authors/update/${author.id}" method="post">
        <div>
            <label>Name:</label>
            <input type="text" name="name" value="${author.name}" required />
        </div>
        <div>
            <label>Email:</label>
            <input type="email" name="email" value="${author.email}" required />
        </div>
        <div>
            <label>Bio:</label>
            <textarea name="bio" rows="3">${author.bio}</textarea>
        </div>
        <button type="submit">Update Author</button>
    </form>
</body>
</html>
