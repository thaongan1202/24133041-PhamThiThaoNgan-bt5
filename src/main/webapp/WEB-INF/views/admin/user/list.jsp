<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Quản lý người dùng</title></head>
<body>
<div class="d-flex justify-content-between align-items-center mb-3">
  <h3 class="mb-0">Quản lý người dùng</h3>
  <a href="/admin/users/add" class="btn btn-primary">+ Thêm người dùng</a>
</div>

<c:if test="${not empty message}">
  <div class="alert alert-success"><c:out value="${message}"/></div>
</c:if>
<c:if test="${not empty warning}">
  <div class="alert alert-danger"><c:out value="${warning}"/></div>
</c:if>

<form action="/admin/users/searchpaginated" method="get" class="row g-2 mb-3">
  <div class="col-md-6">
    <input type="text" name="keyword" class="form-control"
           placeholder="Tìm theo tên đăng nhập, họ tên hoặc email"
           value="<c:out value='${keyword}'/>">
  </div>
  <div class="col-auto"><button class="btn btn-outline-primary">Tìm kiếm</button></div>
  <div class="col-auto ms-auto d-flex align-items-center gap-2">
    <label for="size" class="mb-0">Số dòng/trang</label>
    <select name="size" id="size" class="form-select w-auto" onchange="this.form.submit()">
      <option value="5" ${userPage.size == 5 ? 'selected' : ''}>5</option>
      <option value="10" ${userPage.size == 10 ? 'selected' : ''}>10</option>
      <option value="15" ${userPage.size == 15 ? 'selected' : ''}>15</option>
      <option value="20" ${userPage.size == 20 ? 'selected' : ''}>20</option>
    </select>
  </div>
</form>

<c:choose>
  <c:when test="${!userPage.hasContent()}">
    <div class="alert alert-info">Không có người dùng nào.</div>
  </c:when>
  <c:otherwise>
    <table class="table table-bordered table-hover align-middle bg-white">
      <thead class="table-light">
        <tr>
          <th>STT</th><th>Tên đăng nhập</th><th>Họ tên</th><th>Email</th>
          <th>Số điện thoại</th><th>Vai trò</th><th>Trạng thái</th><th style="width:160px">Thao tác</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${userPage.content}" var="u" varStatus="stt">
          <tr>
            <td>${userPage.number * userPage.size + stt.index + 1}</td>
            <td><c:out value="${u.username}"/></td>
            <td><c:out value="${u.fullname}"/></td>
            <td><c:out value="${u.email}"/></td>
            <td><c:out value="${u.phone}"/></td>
            <td>
              <c:choose>
                <c:when test="${u.role == 'ADMIN'}"><span class="badge bg-danger">ADMIN</span></c:when>
                <c:otherwise><span class="badge bg-secondary">USER</span></c:otherwise>
              </c:choose>
            </td>
            <td>
              <c:choose>
                <c:when test="${u.active}"><span class="badge bg-success">Hoạt động</span></c:when>
                <c:otherwise><span class="badge bg-secondary">Khóa</span></c:otherwise>
              </c:choose>
            </td>
            <td>
              <a class="btn btn-sm btn-warning" href="/admin/users/edit/${u.id}">Sửa</a>
              <form action="/admin/users/delete/${u.id}" method="post" class="d-inline"
                    onsubmit="return confirm('Bạn chắc chắn muốn xóa người dùng này?');">
                <button class="btn btn-sm btn-danger"
                        ${u.id == sessionScope.account.id ? 'disabled' : ''}>Xóa</button>
              </form>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

    <div class="d-flex justify-content-between align-items-center">
      <span class="text-muted">
        Trang ${userPage.number + 1} / ${userPage.totalPages} - Tổng ${userPage.totalElements} người dùng
      </span>

      <c:if test="${userPage.totalPages > 1}">
        <nav>
          <ul class="pagination mb-0">
            <c:url var="prevUrl" value="/admin/users/searchpaginated">
              <c:param name="keyword" value="${keyword}"/>
              <c:param name="size" value="${userPage.size}"/>
              <c:param name="page" value="${userPage.number}"/>
            </c:url>
            <li class="page-item ${userPage.hasPrevious() ? '' : 'disabled'}">
              <a class="page-link" href="${prevUrl}">&laquo;</a>
            </li>

            <c:forEach items="${pageNumbers}" var="pageNumber">
              <c:url var="pageUrl" value="/admin/users/searchpaginated">
                <c:param name="keyword" value="${keyword}"/>
                <c:param name="size" value="${userPage.size}"/>
                <c:param name="page" value="${pageNumber}"/>
              </c:url>
              <li class="page-item ${pageNumber == userPage.number + 1 ? 'active' : ''}">
                <a class="page-link" href="${pageUrl}">${pageNumber}</a>
              </li>
            </c:forEach>

            <c:url var="nextUrl" value="/admin/users/searchpaginated">
              <c:param name="keyword" value="${keyword}"/>
              <c:param name="size" value="${userPage.size}"/>
              <c:param name="page" value="${userPage.number + 2}"/>
            </c:url>
            <li class="page-item ${userPage.hasNext() ? '' : 'disabled'}">
              <a class="page-link" href="${nextUrl}">&raquo;</a>
            </li>
          </ul>
        </nav>
      </c:if>
    </div>
  </c:otherwise>
</c:choose>
</body>
</html>