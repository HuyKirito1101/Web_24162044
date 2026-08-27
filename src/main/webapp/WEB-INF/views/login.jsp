<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 420px; margin: 70px auto; }
        label, input { display: block; width: 100%; box-sizing: border-box; margin: 8px 0; }
        input[type="text"], input[type="password"] { padding: 9px; }
        .remember-group { display: flex; align-items: center; margin: 12px 0; }
        .remember-group input { width: auto; margin-right: 8px; }
        button { padding: 9px 16px; width: 100%; background: #0d6efd; color: white; border: 0; border-radius: 4px; cursor: pointer; font-size: 15px; }
        button:hover { background: #0b5ed7; }
        .alert { color: #842029; background-color: #f8d7da; border-color: #f5c2c7; padding: 10px; border-radius: 4px; margin-bottom: 15px; }
    </style>
</head>
<body>
    <h1>Đăng nhập</h1>

    <c:if test="${not empty alert}">
        <div class="alert"><c:out value="${alert}" /></div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <label for="username">Tên đăng nhập</label>
        <input id="username" name="username" required autofocus>
        
        <label for="password">Mật khẩu</label>
        <input id="password" type="password" name="password" required>
        
        <div class="remember-group">
            <input type="checkbox" id="remember" name="remember">
            <label for="remember" style="margin:0; font-weight:normal;">Nhớ tôi (Remember Me)</label>
        </div>

        <button type="submit">Đăng nhập</button>
    </form>
    <p><small>Tài khoản mẫu: admin / 123456</small></p>
    <p><a href="${pageContext.request.contextPath}/">Về trang chủ</a></p>
</body>
</html>
