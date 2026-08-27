<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Trang chủ</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 700px; margin: 70px auto; line-height: 1.6; }
        a, button { display: inline-block; padding: 9px 16px; background: #0d6efd; color: white; text-decoration: none; border-radius: 4px; border: 0; }
        .btn-jpa { background: #0d6efd; margin-right: 8px; }
        .btn-jdbc { background: #198754; margin-right: 8px; }
    </style>
</head>
<body>
    <h1>Trang chủ</h1>
    <c:choose>
        <c:when test="${not empty sessionScope.user}">
            <p>Đăng nhập thành công. Xin chào, <strong><c:out value="${sessionScope.user.username}" /></strong>!</p>
            <p>
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn-jpa">Quản lý Category (JPA 3.0)</a>
                <a href="${pageContext.request.contextPath}/admin/category/list" class="btn-jdbc">Quản lý Category (JDBC)</a>
                <a href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
            </p>
        </c:when>
        <c:otherwise>
            <p>Chào mừng bạn đến với dự án Jakarta MVC 3 tầng.</p>
            <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
        </c:otherwise>
    </c:choose>
</body>
</html>
