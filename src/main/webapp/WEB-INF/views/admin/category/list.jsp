<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Quản lý danh mục</title></head>
<body>
<div class="d-flex justify-content-between align-items-center mb-3">
  <h3 class="mb-0">Quản lý danh mục</h3>
  <a href="/admin/categories/add" class="btn btn-primary">+ Thêm danh mục</a>
</div>

<c:if test="${not empty message}">
  <div class="alert alert-success"><c:out value="${message}"/></div>
</c:if>

<form action="/admin/categories/searchpaginated" method="get" class="row g-2 mb-3">
  <div class="col-md-6">
    <input type="text" name="name" class="form-control" placeholder="Nhập từ khóa để tìm"
           value="<c:out value='${name}'/>">
  </div>
  <div class="col-auto"><button class="btn btn-outline-primary">Tìm kiếm</button></div>
  <div class="col-auto ms-auto d-flex align-items-center gap-2">
    <label for="size" class="mb-0">Số dòng/trang</label>
    <select name="size" id="size" class="form-select w-auto" onchange="this.form.submit()">
      <option value="3" ${categoryPage.size == 3 ? 'selected' : ''}>3</option>
      <option value="5" ${categoryPage.size == 5 ? 'selected' : ''}>5</option>
      <option value="10" ${categoryPage.size == 10 ? 'selected' : ''}>10</option>
      <option value="15" ${categoryPage.size == 15 ? 'selected' : ''}>15</option>
      <option value="20" ${categoryPage.size == 20 ? 'selected' : ''}>20</option>
    </select>
  </div>
</form>

<c:choose>
  <c:when test="${!categoryPage.hasContent()}">
    <div class="alert alert-info">Không có danh mục nào.</div>
  </c:when>
  <c:otherwise>
    <table class="table table-bordered table-hover align-middle bg-white">
      <thead class="table-light">
        <tr><th>STT</th><th>Ảnh</th><th>Tên danh mục</th><th>Trạng thái</th><th style="width:160px">Thao tác</th></tr>
      </thead>
      <tbody>
        <c:forEach items="${categoryPage.content}" var="cate" varStatus="stt">
          <tr>
            <td>${categoryPage.number * categoryPage.size + stt.index + 1}</td>
            <td>
              <c:if test="${not empty cate.images}">
                <img src="<c:out value='${cate.images}'/>" height="48" alt="">
              </c:if>
            </td>
            <td><c:out value="${cate.name}"/></td>
            <td>
              <c:choose>
                <c:when test="${cate.status == 1}"><span class="badge bg-success">Hoạt động</span></c:when>
                <c:otherwise><span class="badge bg-secondary">Khóa</span></c:otherwise>
              </c:choose>
            </td>
            <td>
              <a class="btn btn-sm btn-warning" href="/admin/categories/edit/${cate.id}">Sửa</a>
              <form action="/admin/categories/delete/${cate.id}" method="post" class="d-inline"
                    onsubmit="return confirm('Bạn chắc chắn muốn xóa danh mục này?');">
                <button class="btn btn-sm btn-danger">Xóa</button>
              </form>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

    <div class="d-flex justify-content-between align-items-center">
      <span class="text-muted">
        Trang ${categoryPage.number + 1} / ${categoryPage.totalPages} - Tổng ${categoryPage.totalElements} danh mục
      </span>

      <c:if test="${categoryPage.totalPages > 1}">
        <nav>
          <ul class="pagination mb-0">
            <c:url var="prevUrl" value="/admin/categories/searchpaginated">
              <c:param name="name" value="${name}"/>
              <c:param name="size" value="${categoryPage.size}"/>
              <c:param name="page" value="${categoryPage.number}"/>
            </c:url>
            <li class="page-item ${categoryPage.hasPrevious() ? '' : 'disabled'}">
              <a class="page-link" href="${prevUrl}">&laquo;</a>
            </li>

            <c:forEach items="${pageNumbers}" var="pageNumber">
              <c:url var="pageUrl" value="/admin/categories/searchpaginated">
                <c:param name="name" value="${name}"/>
                <c:param name="size" value="${categoryPage.size}"/>
                <c:param name="page" value="${pageNumber}"/>
              </c:url>
              <li class="page-item ${pageNumber == categoryPage.number + 1 ? 'active' : ''}">
                <a class="page-link" href="${pageUrl}">${pageNumber}</a>
              </li>
            </c:forEach>

            <c:url var="nextUrl" value="/admin/categories/searchpaginated">
              <c:param name="name" value="${name}"/>
              <c:param name="size" value="${categoryPage.size}"/>
              <c:param name="page" value="${categoryPage.number + 2}"/>
            </c:url>
            <li class="page-item ${categoryPage.hasNext() ? '' : 'disabled'}">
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