<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../layout/header.jsp" %>

        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">

                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2>${modoEditar ? 'Editar Producto' : 'Crear Nuevo Producto'}</h2>
                    <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left"></i> Volver
                    </a>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <strong><i class="fas fa-exclamation-triangle"></i> Error:</strong>
                        <c:out value="${error}" />
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <div class="card shadow-sm">
                    <div class="card-body">
                        <form
                            action="${pageContext.request.contextPath}/admin/products/${modoEditar ? 'update' : 'new'}"
                            method="post">

                            <c:if test="${modoEditar}">
                                <input type="hidden" name="id" value="${producto.id}">
                            </c:if>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <label for="codigo" class="form-label">Código (Opcional)</label>
                                    <input type="text" class="form-control" id="codigo" name="codigo"
                                           value="<c:out value='${producto.codigo}'/>" placeholder="Ej: m1, t1"
                                           pattern="^[a-zA-Z0-9]+$"
                                           title="Solo letras y números, sin espacios ni caracteres especiales">
                                </div>
                                <div class="col-md-8">
                                    <label for="nombre_producto" class="form-label">Nombre del Producto *</label>
                                    <input type="text" class="form-control" id="nombre_producto" name="nombre_producto"
                                        value="<c:out value='${producto.nombreProducto}'/>" required maxlength="100">
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="descripcion" class="form-label">Descripción</label>
                                <textarea class="form-control" id="descripcion" name="descripcion"
                                    rows="3"><c:out value="${producto.descripcion}"/></textarea>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <label for="categoria_id" class="form-label">Categoría *</label>
                                    <select class="form-select" id="categoria_id" name="categoria_id" required>
                                        <option value="">Seleccione...</option>
                                        <c:forEach var="c" items="${categorias}">
                                            <option value="${c.id}" ${producto.categoriaId==c.id ? 'selected' : '' }>
                                                <c:out value="${c.nombreCategoria}" />
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="precio" class="form-label">Precio ($) *</label>
                                    <input type="number" class="form-control" id="precio" name="precio"
                                           value="${producto.precio}" required min="0.01" step="0.01"
                                           title="El precio debe ser mayor a 0">
                                </div>
                                <div class="col-md-4">
                                    <label for="stock" class="form-label">Stock Inicial *</label>
                                    <input type="number" class="form-control" id="stock" name="stock"
                                        value="${producto != null ? producto.stock : 0}" required min="0">
                                </div>
                            </div>

                            <div class="mb-4">
                                <label for="imagen_url" class="form-label">URL de la Imagen (Opcional)</label>
                                <input type="url" class="form-control" id="imagen_url" name="imagen_url"
                                       value="<c:out value='${producto.imagenUrl}'/>" placeholder="https://ejemplo.com/imagen.jpg"
                                       pattern="https?://.+"
                                       title="Debe ser una URL válida que comience con http:// o https://">
                            </div>

                            <div class="form-check form-switch mb-4">
                                <input class="form-check-input" type="checkbox" role="switch" id="is_active"
                                    name="is_active" ${producto==null || producto.active ? 'checked' : '' }>
                                <label class="form-check-label" for="is_active">Producto Activo (Visible en
                                    tienda)</label>
                            </div>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="${pageContext.request.contextPath}/admin/products"
                                    class="btn btn-light me-md-2">Cancelar</a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save"></i> ${modoEditar ? 'Guardar Cambios' : 'Crear Producto'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

            </div>
        </div>

<%@ include file="../layout/footer.jsp" %>