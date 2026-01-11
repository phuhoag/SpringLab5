<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Result</title>
</head>
<body>

<h2>Employee Information</h2>

<p>Họ tên: ${employee.name}</p>
<p>Giới tính: ${employee.gender}</p>
<p>Phòng ban: ${employee.department}</p>

<p>Kỹ năng:</p>
<ul>
    <c:forEach var="skill" items="${employee.skills}">
        <li>${skill}</li>
    </c:forEach>
</ul>

</body>
</html>
