<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
// Redirigir la raíz de la aplicación a la página de administración de productos
response.sendRedirect(request.getContextPath() + "/admin/products");
%>