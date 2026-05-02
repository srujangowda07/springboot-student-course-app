<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Update Student</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f4f6f8;
            padding: 20px;
        }

        .container {
            width: 400px;
            margin: auto;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #333;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            width: 100%;
            padding: 10px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background-color: #1e7e34;
        }

        a {
            display: block;
            text-align: center;
            margin-top: 10px;
            text-decoration: none;
            color: #007bff;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Update Student</h2>

    <form action="/update" method="post">
        <input type="hidden" name="id" value="${student.id}"/>

        <input type="text" name="name" value="${student.name}" required/>
        <input type="email" name="email" value="${student.email}" required/>

        <select name="course.id">
            <c:forEach var="course" items="${courses}">
                <option value="${course.id}"
                    <c:if test="${course.id == student.course.id}">selected</c:if>>
                    ${course.name}
                </option>
            </c:forEach>
        </select>

        <button type="submit">Update</button>
    </form>

    <a href="/students">Back to List</a>
</div>

</body>
</html>