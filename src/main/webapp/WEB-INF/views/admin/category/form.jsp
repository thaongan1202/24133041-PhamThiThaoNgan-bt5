<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title><c:choose><c:when test="${isEdit}">Sửa danh mục</c:when><c:otherwise>Thêm danh mục</c:otherwise></c:choose></title>
</head>
<body>
<div class="row">
  <div class="col-lg-7">
    <div class="card shadow-sm"><div class="card-body p-4">
      <h3 class="mb-3">
        <c:choose><c:when test="${isEdit}">Sửa danh mục</c:when><c:otherwise>Thêm danh mục</c:otherwise></c:choose>
      </h3>

      <c:if test="${not empty alert}"><div class="alert alert-danger"><c:out value="${alert}"/></div></c:if>

      <form action="/admin/categories/save" method="post" class="needs-validation" novalidate>
        <c:if test="${isEdit}"><input type="hidden" name="id" value="${category.id}"></c:if>

        <div class="mb-3">
          <label for="name" class="form-label">Tên danh mục</label>
          <input type="text" class="form-control" id="name" name="name" required maxlength="255"
                 value="<c:out value='${category.name}'/>">
          <div class="invalid-feedback">Tên danh mục không được để trống (tối đa 255 ký tự).</div>
        </div>

        <div class="mb-3">
          <label for="images" class="form-label">Link ảnh</label>
          <input type="url" class="form-control" id="images" name="images" maxlength="500"
                 value="<c:out value='${category.images}'/>" placeholder="https://...">
          <div class="invalid-feedback">Link ảnh phải bắt đầu bằng http:// hoặc https://.</div>
        </div>

        <div class="mb-3">
          <label class="form-label d-block">Trạng thái</label>
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio" id="st1" name="status" value="1" ${category.status == 1 ? 'checked' : ''}>
            <label class="form-check-label" for="st1">Hoạt động</label>
          </div>
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio" id="st0" name="status" value="0" ${category.status != 1 ? 'checked' : ''}>
            <label class="form-check-label" for="st0">Khóa</label>
          </div>
        </div>

        <button type="submit" class="btn btn-primary">
          <c:choose><c:when test="${isEdit}">Cập nhật</c:when><c:otherwise>Thêm</c:otherwise></c:choose>
        </button>
        <a href="/admin/categories" class="btn btn-secondary">Hủy</a>
      </form>
    </div></div>
  </div>
</div>
</body>
</html>