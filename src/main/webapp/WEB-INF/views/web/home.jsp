<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Trang chủ</title></head>
<body>
  <div class="p-5 bg-white rounded shadow-sm">
    <h2>Chào mừng đến với Shopping</h2>
    <c:if test="${not empty sessionScope.account}">
      <p>Xin chào, <b><c:out value="${sessionScope.account.fullname}"/></b></p>
    </c:if>
  </div>
</body>
</html>
