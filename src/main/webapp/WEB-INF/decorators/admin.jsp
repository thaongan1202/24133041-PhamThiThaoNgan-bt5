<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><sitemesh:write property="title"/> - Quản trị</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <sitemesh:write property="head"/>
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="/admin/categories">Quản trị Shopping</a>
    <div class="d-flex align-items-center gap-2 text-white">
      <span>Xin chào, <c:out value="${sessionScope.account.fullname}"/></span>
      <a class="btn btn-sm btn-outline-light" href="/">Trang chủ</a>
      <a class="btn btn-sm btn-outline-light" href="/logout">Đăng xuất</a>
    </div>
  </div>
</nav>

<div class="container-fluid">
  <div class="row">
    <aside class="col-md-2 bg-white border-end p-3" style="min-height: calc(100vh - 56px)">
      <div class="list-group" id="sidebar">
        <a href="/admin/categories" class="list-group-item list-group-item-action">Danh mục</a>
        <a href="/admin/users" class="list-group-item list-group-item-action">Người dùng</a>
      </div>
    </aside>
    <main class="col-md-10 p-4">
      <sitemesh:write property="body"/>
    </main>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
document.querySelectorAll('#sidebar a').forEach(function (a) {
  if (location.pathname.indexOf(a.getAttribute('href')) === 0) a.classList.add('active');
});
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