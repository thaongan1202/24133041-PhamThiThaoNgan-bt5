<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title><c:choose><c:when test="${isEdit}">Sửa người dùng</c:when><c:otherwise>Thêm người dùng</c:otherwise></c:choose></title>
</head>
<body>
<div class="row">
  <div class="col-lg-7">
    <div class="card shadow-sm"><div class="card-body p-4">
      <h3 class="mb-3">
        <c:choose><c:when test="${isEdit}">Sửa người dùng</c:when><c:otherwise>Thêm người dùng</c:otherwise></c:choose>
      </h3>

      <c:if test="${not empty alert}"><div class="alert alert-danger"><c:out value="${alert}"/></div></c:if>

      <form action="/admin/users/save" method="post" class="needs-validation" novalidate>
        <c:if test="${isEdit}"><input type="hidden" name="id" value="${user.id}"></c:if>

        <div class="mb-3">
          <label for="username" class="form-label">Tên đăng nhập</label>
          <input type="text" class="form-control" id="username" name="username" required
                 pattern="[A-Za-z0-9_]{4,30}" value="<c:out value='${user.username}'/>"
                 <c:if test="${isEdit}">readonly</c:if>>
          <div class="invalid-feedback">4-30 ký tự, chỉ gồm chữ, số và dấu gạch dưới.</div>
        </div>

        <div class="mb-3">
          <label for="fullname" class="form-label">Họ tên</label>
          <input type="text" class="form-control" id="fullname" name="fullname" required
                 minlength="2" maxlength="100" value="<c:out value='${user.fullname}'/>">
          <div class="invalid-feedback">Họ tên từ 2 đến 100 ký tự.</div>
        </div>

        <div class="mb-3">
          <label for="email" class="form-label">Email</label>
          <input type="email" class="form-control" id="email" name="email" required maxlength="255"
                 value="<c:out value='${user.email}'/>">
          <div class="invalid-feedback">Vui lòng nhập email hợp lệ.</div>
        </div>

        <div class="mb-3">
          <label for="phone" class="form-label">Số điện thoại</label>
          <input type="text" class="form-control" id="phone" name="phone" required pattern="0[0-9]{9}"
                 value="<c:out value='${user.phone}'/>">
          <div class="invalid-feedback">Số điện thoại gồm 10 chữ số, bắt đầu bằng 0.</div>
        </div>

        <div class="mb-3">
          <label for="password" class="form-label">
            <c:choose>
              <c:when test="${isEdit}">Mật khẩu mới (để trống nếu không đổi)</c:when>
              <c:otherwise>Mật khẩu</c:otherwise>
            </c:choose>
          </label>
          <input type="password" class="form-control" id="password" name="password"
                 minlength="6" maxlength="50" <c:if test="${!isEdit}">required</c:if>>
          <div class="invalid-feedback">Mật khẩu từ 6 đến 50 ký tự.</div>
        </div>

        <div class="mb-3">
          <label for="role" class="form-label">Vai trò</label>
          <select class="form-select" id="role" name="role">
            <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>USER</option>
            <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
          </select>
        </div>

        <div class="mb-3">
          <label class="form-label d-block">Trạng thái</label>
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio" id="act1" name="active" value="1" ${user.active ? 'checked' : ''}>
            <label class="form-check-label" for="act1">Hoạt động</label>
          </div>
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio" id="act0" name="active" value="0" ${!user.active ? 'checked' : ''}>
            <label class="form-check-label" for="act0">Khóa</label>
          </div>
        </div>

        <button type="submit" class="btn btn-primary">
          <c:choose><c:when test="${isEdit}">Cập nhật</c:when><c:otherwise>Thêm</c:otherwise></c:choose>
        </button>
        <a href="/admin/users" class="btn btn-secondary">Hủy</a>
      </form>
    </div></div>
  </div>
</div>
</body>
</html>