<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Kết quả</title>
</head>
<body>
<h2>Thông tin bạn đã nhập:</h2>

<p>Họ và tên: ${firstName} ${lastName}</p>
<p>Username: ${empty username ? "(không nhập)" : username}</p>
<p>Email: ${email}</p>
<p>Facebook: ${empty facebook ? "(không nhập)" : facebook}</p>
<p>Giới thiệu: ${empty bio ? "(không nhập)" : bio}</p>



<a href="${pageContext.request.contextPath}/index.jsp">Quay lại</a>
</body>
</html>
