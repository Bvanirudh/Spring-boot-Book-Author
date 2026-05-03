<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
    <style>
        body { font-family: sans-serif; margin: 20px; background-color: #f8d7da; color: #721c24; }
        .error-container { border: 1px solid #f5c6cb; padding: 20px; background-color: #f8d7da; width: 50%; margin: 0 auto; margin-top: 50px; text-align: center; border-radius: 5px; }
        a { display: inline-block; margin-top: 20px; text-decoration: none; color: #fff; background-color: #007bff; padding: 10px 15px; border-radius: 4px; }
        a:hover { background-color: #0056b3; }
    </style>
</head>
<body>
    <div class="error-container">
        <h2>Oops! Something went wrong.</h2>
        <p><strong>Error:</strong> ${errorMessage}</p>
        <a href="/books-join">Return to Home</a>
    </div>
</body>
</html>
