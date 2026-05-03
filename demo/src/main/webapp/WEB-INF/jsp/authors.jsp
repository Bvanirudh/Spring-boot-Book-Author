<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Authors List</title>
    <style>
        body { font-family: sans-serif; margin: 20px; }
        table { border-collapse: collapse; width: 100%; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <h2>Authors List</h2>
    <div class="nav" style="margin-bottom: 20px;">
        <a href="/authors" style="margin-right: 15px; text-decoration: none; color: #007bff; font-weight: bold;">Manage Authors</a>
        <a href="/books" style="margin-right: 15px; text-decoration: none; color: #007bff; font-weight: bold;">Manage Books</a>
        <a href="/books-join" style="margin-right: 15px; text-decoration: none; color: #007bff; font-weight: bold;">Books with Authors</a>
        <a href="/authors/add" style="margin-right: 15px; text-decoration: none; color: #007bff; font-weight: bold;">Add New Author</a>
    </div>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Bio</th>
            <th>Action</th>
        </tr>
        <c:forEach var="author" items="${authors}">
            <tr>
                <td>${author.id}</td>
                <td>${author.name}</td>
                <td>${author.email}</td>
                <td>${author.bio}</td>
                <td><a href="/authors/edit/${author.id}">Edit</a></td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
