<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="../layout/header.jsp" %>

            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Catálogo de Productos</h2>
                <a href="${pageContext.request.contextPath}/admin/products/new" class="btn btn-success">
                    <i class="fas fa-plus"></i> Nuevo Producto
                </a>
            </div>

            <!-- Mensajes Flash -->
            <c:if test="${not empty param.msg}">
                <c:choose>
                    <c:when test="${param.msg == 'created'}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            Producto creado exitosamente. <button type="button" class="btn-close"
                                data-bs-dismiss="alert"></button>
                        </div>
                    </c:when>
                    <c:when test="${param.msg == 'updated'}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            Producto actualizado exitosamente. <button type="button" class="btn-close"
                                data-bs-dismiss="alert"></button>
                        </div>
                    </c:when>
                    <c:when test="${param.msg == 'deleted'}">
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            Producto eliminado correctamente. <button type="button" class="btn-close"
                                data-bs-dismiss="alert"></button>
                        </div>
                    </c:when>
                </c:choose>
            </c:if>
            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <c:out value="${param.error}" />
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Buscador y Filtro -->
            <div class="card mb-4 shadow-sm">
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/admin/products" method="get" class="row g-3">
                        <div class="col-md-5">
                            <input type="text" name="q" class="form-control" placeholder="Buscar por nombre..."
                                value="<c:out value='${searchQ}'/>">
                        </div>
                        <div class="col-md-4">
                            <select name="cat" class="form-select">
                                <option value="">Todas las categorías</option>
                                <c:forEach var="c" items="${categorias}">
                                    <option value="${c.id}" ${searchCat==c.id ? 'selected' : '' }>
                                        <c:out value="${c.nombreCategoria}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-search"></i> Filtrar
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Tabla de Productos -->
            <div class="card shadow-sm">
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover table-striped mb-0 align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Cód.</th>
                                    <th>Imagen</th>
                                    <th>Nombre</th>
                                    <th>Categoría</th>
                                    <th>Precio</th>
                                    <th>Stock</th>
                                    <th>Estado</th>
                                    <th class="text-center">Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${productos}">
                                    <tr>
                                        <td><strong>
                                                <c:out value="${p.codigo}" />
                                            </strong></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty p.imagenUrl}">
                                                    <img src="<c:out value='${p.imagenUrl}'/>" alt="${p.nombreProducto}"
                                                        width="40" height="40" class="rounded object-fit-cover">
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="bg-secondary rounded m-auto text-white d-flex align-items-center justify-content-center"
                                                        style="width: 40px; height: 40px; font-size: 12px;">N/A</div>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:out value="${p.nombreProducto}" />
                                        </td>
                                        <td><span class="badge bg-secondary">
                                                <c:out value="${p.categoriaNombre}" />
                                            </span></td>
                                        <td>$
                                            <fmt:formatNumber value="${p.precio}" pattern="#,##0" />
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${p.stock <= 5}"><span
                                                        class="text-danger fw-bold">${p.stock}</span></c:when>
                                                <c:otherwise>${p.stock}</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${p.active}"><span class="badge bg-success">Activo</span>
                                                </c:when>
                                                <c:otherwise><span class="badge bg-danger">Inactivo</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="text-center">
                                            <a href="${pageContext.request.contextPath}/admin/products/edit?id=${p.id}"
                                                class="btn btn-sm btn-outline-primary" title="Editar">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <a href="${pageContext.request.contextPath}/admin/products/delete?id=${p.id}"
                                                class="btn btn-sm btn-outline-danger" title="Eliminar">
                                                <i class="fas fa-trash-alt"></i>
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty productos}">
                                    <tr>
                                        <td colspan="8" class="text-center py-4 text-muted">No se encontraron productos
                                            en el catálogo.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

<%@ include file="../layout/footer.jsp" %>