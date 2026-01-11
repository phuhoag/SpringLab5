<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<html>
<head>
    <title>Lab 5 - Add Employee</title>
</head>
<body>

<h2>Add Employee</h2>

<form:form method="post" action="/lab5/result" modelAttribute="employee">

    <p>
        Họ tên:
        <form:input path="name"/>
    </p>

    <p>
        Giới tính:
        <form:radiobutton path="gender" value="Nam"/> Nam
        <form:radiobutton path="gender" value="Nữ"/> Nữ
    </p>

    <p>
        Phòng ban:
        <form:select path="department" items="${departments}"/>
    </p>

    <p>
        Kỹ năng:
        <form:checkbox path="skills" value="Java"/> Java
        <form:checkbox path="skills" value="C#"/> C#
        <form:checkbox path="skills" value="Python"/> Python
    </p>

    <p>
        <button type="submit">Submit</button>
    </p>

</form:form>

</body>
</html>
