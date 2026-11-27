<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><sitemesh:write property="title"/> - Shopping</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <sitemesh:write property="head"/>
</head>
<body class="d-flex flex-column min-vh-100 bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand" href="/">Shopping</a>
    <ul class="navbar-nav me-auto">
      <li class="nav-item"><a class="nav-link" href="/">Trang chủ</a></li>
    </ul>
    <ul class="navbar-nav">
      <c:choose>
        <c:when test="${not empty sessionScope.account}">
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
              <c:out value="${sessionScope.account.fullname}"/>
            </a>
            <ul class="dropdown-menu dropdown-menu-end">
              <c:if test="${sessionScope.account.role == 'ADMIN'}">
                <li><a class="dropdown-item" href="/admin/categories">Trang quản trị</a></li>
                <li><hr class="dropdown-divider"></li>
              </c:if>
              <li><a class="dropdown-item" href="/logout">Đăng xuất</a></li>
            </ul>
          </li>
        </c:when>
        <c:otherwise>
          <li class="nav-item"><a class="nav-link" href="/login">Đăng nhập</a></li>
          <li class="nav-item"><a class="nav-link" href="/register">Đăng ký</a></li>
        </c:otherwise>
      </c:choose>
    </ul>
  </div>
</nav>

<main class="container py-4 flex-grow-1">
  <sitemesh:write property="body"/>
</main>

<footer class="bg-dark text-white-50 text-center py-3">&copy; 2026 Shopping - Lập trình Web</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
document.querySelectorAll('form.needs-validation').forEach(function (form) {
  form.addEventListener('submit', function (e) {
    if (!form.checkValidity()) { e.preventDefault(); e.stopPropagation(); }
    form.classList.add('was-validated');
  });
});
document.querySelectorAll('[data-match]').forEach(function (el) {
  var other = document.querySelector(el.dataset.match);
  function check() { el.setCustomValidity(el.value !== other.value ? 'Không khớp' : ''); }
  el.addEventListener('input', check);
  other.addEventListener('input', check);
});
</script>
</body>
</html>