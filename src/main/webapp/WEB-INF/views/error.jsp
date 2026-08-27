<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Lỗi đăng nhập</title>
    <style>body { font-family: Arial, sans-serif; max-width: 500px; margin: 70px auto; } .error { color: #b42318; }</style>
</head>
<body>
    <h1>Đăng nhập thất bại</h1>
    <p class="error"><c:out value="${sessionScope.loginError}" default="Có lỗi xảy ra." /></p>
    <c:remove var="loginError" scope="session" />
    <p><a href="${pageContext.request.contextPath}/login">Thử lại</a></p>
</body>
</html>
