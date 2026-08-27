<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thêm mới Category JPA</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 500px; margin: 40px auto; }
        label { font-weight: bold; }
        input[type="text"], input[type="file"] { width: 100%; box-sizing: border-box; padding: 8px; margin: 6px 0 15px 0; }
        input[type="radio"] { margin-right: 5px; }
        input[type="submit"] { padding: 9px 18px; background: #198754; color: white; border: 0; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <h2>Thêm mới Category (JPA)</h2>
    <form action="<c:url value='/admin/category/insert'/>" method="post" enctype="multipart/form-data">
        <label for="categoryname">Category name:</label><br>
        <input type="text" id="categoryname" name="categoryname" required><br>

        <label for="images">Link images (Online URL):</label><br>
        <input type="text" id="images" name="images" placeholder="https://example.com/image.jpg"><br>

        <label for="images1">Upload images (Tải từ máy tính):</label><br>
        <input type="file" id="images1" name="images1"><br>

        <label>Status:</label><br>
        <input type="radio" id="ston" name="status" value="1" checked>
        <label for="ston" style="font-weight:normal;">Hoạt động</label>&nbsp;&nbsp;
        <input type="radio" id="stoff" name="status" value="0">
        <label for="stoff" style="font-weight:normal;">Khóa</label>
        <br><br>
        <input type="submit" value="Insert">
        <a href="<c:url value='/admin/categories'/>" style="margin-left: 10px;">Hủy</a>
    </form>
</body>
</html>
