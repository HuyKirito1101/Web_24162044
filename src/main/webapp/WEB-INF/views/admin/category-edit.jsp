<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chỉnh sửa Category JPA</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 500px; margin: 40px auto; }
        label { font-weight: bold; }
        input[type="text"], input[type="file"] { width: 100%; box-sizing: border-box; padding: 8px; margin: 6px 0 15px 0; }
        input[type="radio"] { margin-right: 5px; }
        input[type="submit"] { padding: 9px 18px; background: #0d6efd; color: white; border: 0; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <h2>Chỉnh sửa Category (JPA)</h2>
    <form action="<c:url value='/admin/category/update'/>" method="post" enctype="multipart/form-data">
        <input type="text" name="categoryid" value="${cate.categoryId}" hidden="hidden">

        <label for="categoryname">Category name:</label><br>
        <input type="text" id="categoryname" name="categoryname" value="<c:out value='${cate.categoryname}'/>" required><br>

        <label for="images">Link images (Online URL):</label><br>
        <input type="text" id="images" name="images" value="<c:out value='${cate.images}'/>"><br>

        <c:choose>
            <c:when test="${not empty cate.images and cate.images.startsWith('http')}">
                <c:url value="${cate.images}" var="imgUrl"></c:url>
            </c:when>
            <c:otherwise>
                <c:url value="/image?fname=${cate.images}" var="imgUrl"></c:url>
            </c:otherwise>
        </c:choose>
        <img height="150" width="200" src="${imgUrl}" alt="${cate.categoryname}" /><br><br>

        <label for="images1">Upload images (Đổi ảnh từ máy tính):</label><br>
        <input type="file" id="images1" name="images1"><br>

        <label>Status:</label><br>
        <input type="radio" id="ston" name="status" value="1" ${cate.status == 1 ? 'checked' : ''}>
        <label for="ston" style="font-weight:normal;">Hoạt động</label>&nbsp;&nbsp;
        <input type="radio" id="stoff" name="status" value="0" ${cate.status != 1 ? 'checked' : ''}>
        <label for="stoff" style="font-weight:normal;">Khóa</label>
        <br><br>
        <input type="submit" value="Update">
        <a href="<c:url value='/admin/categories'/>" style="margin-left: 10px;">Hủy</a>
    </form>
</body>
</html>
