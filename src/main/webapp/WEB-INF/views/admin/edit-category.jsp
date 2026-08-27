<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chỉnh sửa danh mục</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 500px; margin: 40px auto; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 6px; font-weight: bold; }
        input[type="text"], input[type="file"] { width: 100%; box-sizing: border-box; padding: 9px; }
        button { padding: 9px 16px; border-radius: 4px; border: 0; cursor: pointer; font-size: 14px; }
        .btn-submit { background: #0d6efd; color: white; }
        .btn-cancel { background: #6c757d; color: white; text-decoration: none; display: inline-block; margin-left: 8px; font-size: 14px; }
        .current-img { margin: 8px 0; border-radius: 4px; object-fit: cover; }
    </style>
</head>
<body>
    <h2>Chỉnh sửa danh mục</h2>

    <form action="${pageContext.request.contextPath}/admin/category/edit" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="${category.id}" />

        <div class="form-group">
            <label for="name">Tên danh mục:</label>
            <input type="text" id="name" name="name" value="<c:out value='${category.name}'/>" required />
        </div>

        <div class="form-group">
            <label>Ảnh hiện tại:</label>
            <c:choose>
                <c:when test="${not empty category.icon}">
                    <c:url value="/image?fname=${category.icon}" var="imgUrl"/>
                    <div><img class="current-img" height="100" width="120" src="${imgUrl}" alt="${category.name}" /></div>
                </c:when>
                <c:otherwise>
                    <div><i>Chưa có ảnh</i></div>
                </c:otherwise>
            </c:choose>
            
            <label for="icon" style="margin-top: 10px;">Chọn ảnh mới (nếu muốn thay đổi):</label>
            <input type="file" id="icon" name="icon" accept="image/*" />
        </div>

        <button type="submit" class="btn-submit">Lưu thay đổi</button>
        <a href="${pageContext.request.contextPath}/admin/category/list" class="btn-cancel" style="padding: 9px 16px;">Hủy</a>
    </form>
</body>
</html>
