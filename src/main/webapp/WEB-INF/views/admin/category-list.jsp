<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh sách Category JPA</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 900px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; vertical-align: middle; }
        th { background-color: #f8f9fa; }
        a { text-decoration: none; color: #0d6efd; }
        .btn-add { display: inline-block; padding: 9px 16px; background: #198754; color: white; border-radius: 4px; font-weight: bold; }
    </style>
</head>
<body>
    <h2>Quản lý Danh mục (JPA 3.0 & Jakarta 6.0)</h2>
    <a href="<c:url value='/admin/category/add'/>" class="btn-add">+ Add Category</a><br><br>
    <hr>
    <table>
        <thead>
            <tr>
                <th>STT</th>
                <th>Images</th>
                <th>Category name</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${listcate}" var="cate" varStatus="STT">
                <tr>
                    <td>${STT.index + 1}</td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty cate.images and cate.images.startsWith('http')}">
                                <c:url value="${cate.images}" var="imgUrl"></c:url>
                            </c:when>
                            <c:otherwise>
                                <c:url value="/image?fname=${cate.images}" var="imgUrl"></c:url>
                            </c:otherwise>
                        </c:choose>
                        <img height="100" width="140" src="${imgUrl}" alt="${cate.categoryname}" />
                    </td>
                    <td><strong><c:out value="${cate.categoryname}" /></strong></td>
                    <td>
                        <c:choose>
                            <c:when test="${cate.status == 1}">
                                <span style="color: green; font-weight: bold;">Hoạt động</span>
                            </c:when>
                            <c:otherwise>
                                <span style="color: red;">Khóa</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <a href="<c:url value='/admin/category/edit?id=${cate.categoryId}'/>">Sửa</a> |
                        <a href="<c:url value='/admin/category/delete?id=${cate.categoryId}'/>" onclick="return confirm('Bạn có chắc chắn muốn xóa?');">Xóa</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty listcate}">
                <tr>
                    <td colspan="5" style="text-align: center;">Chưa có danh mục nào.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
    <p style="margin-top:20px;"><a href="${pageContext.request.contextPath}/home">Quay lại trang chủ</a></p>
</body>
</html>
