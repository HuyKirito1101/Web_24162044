<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thêm danh mục mới</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 500px; margin: 40px auto; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 6px; font-weight: bold; }
        input[type="text"], input[type="file"] { width: 100%; box-sizing: border-box; padding: 9px; }
        button { padding: 9px 16px; border-radius: 4px; border: 0; cursor: pointer; font-size: 14px; }
        .btn-submit { background: #198754; color: white; }
        .btn-cancel { background: #6c757d; color: white; text-decoration: none; display: inline-block; margin-left: 8px; font-size: 14px; }
    </style>
</head>
<body>
    <h2>Thêm danh mục mới</h2>

    <form action="${pageContext.request.contextPath}/admin/category/add" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="name">Tên danh mục:</label>
            <input type="text" id="name" name="name" placeholder="Nhập tên danh mục (ví dụ: Quần Áo Nam)" required />
        </div>

        <div class="form-group">
            <label for="icon">Ảnh đại diện:</label>
            <input type="file" id="icon" name="icon" accept="image/*" />
        </div>

        <button type="submit" class="btn-submit">Thêm danh mục</button>
        <a href="${pageContext.request.contextPath}/admin/category/list" class="btn-cancel" style="padding: 9px 16px;">Hủy</a>
    </form>
</body>
</html>
