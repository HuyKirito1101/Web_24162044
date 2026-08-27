<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý danh mục</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 900px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; vertical-align: middle; }
        th { background-color: #f8f9fa; }
        .btn { padding: 8px 14px; text-decoration: none; border-radius: 4px; display: inline-block; font-size: 14px; }
        .btn-add { background: #198754; color: white; margin-bottom: 10px; }
        .btn-edit { background: #ffc107; color: #000; }
        .btn-delete { background: #dc3545; color: white; margin-left: 5px; }
        img { border-radius: 4px; object-fit: cover; }
    </style>
</head>
<body>
    <h2>Quản lý danh mục</h2>
    <a href="${pageContext.request.contextPath}/admin/category/add" class="btn btn-add">+ Thêm danh mục mới</a>

    <table>
        <thead>
            <tr>
                <th>STT</th>
                <th>Hình ảnh</th>
                <th>Tên danh mục</th>
                <th>Hành động</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${cateList}" var="cate" varStatus="STT">
                <tr>
                    <td>${STT.index + 1}</td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty cate.icon}">
                                <c:url value="/image?fname=${cate.icon}" var="imgUrl"/>
                                <img height="90" width="110" src="${imgUrl}" alt="${cate.name}" />
                            </c:when>
                            <c:otherwise>
                                <i>Chưa có ảnh</i>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td><strong><c:out value="${cate.name}"/></strong></td>
                    <td>
                        <c:url value="/admin/category/edit?id=${cate.id}" var="editUrl"/>
                        <a href="${editUrl}" class="btn btn-edit">Sửa</a>

                        <c:url value="/admin/category/delete?id=${cate.id}" var="deleteUrl"/>
                        <a href="${deleteUrl}" class="btn btn-delete" onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục này?');">Xóa</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty cateList}">
                <tr>
                    <td colspan="4" style="text-align: center;">Chưa có danh mục nào.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
    <p style="margin-top:20px;"><a href="${pageContext.request.contextPath}/home">Quay lại trang chủ</a></p>
</body>
</html>
