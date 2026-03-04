<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../layout/header.jsp" %>

        <div class="row justify-content-center mt-5">
            <div class="col-md-6 col-lg-5">
                <div class="card shadow border-danger">
                    <div class="card-header bg-danger text-white">
                        <h4 class="mb-0"><i class="fas fa-exclamation-triangle"></i> Confirmar Eliminación</h4>
                    </div>
                    <div class="card-body text-center py-4">
                        <i class="fas fa-trash-alt fa-4x text-danger mb-3"></i>
                        <p class="lead">¿Estás seguro de que deseas eliminar permanentemente el producto?</p>
                        <h5 class="fw-bold mb-4">"
                            <c:out value="${producto.nombreProducto}" />"
                        </h5>

                        <p class="text-muted small mb-4">
                            Advertencia: Esta acción no se puede deshacer. Si el producto ya tiene pedidos asociados,
                            la eliminación podría fallar o afectar el historial. Considera "desactivarlo" editando el
                            producto en lugar de eliminarlo.
                        </p>

                        <form action="${pageContext.request.contextPath}/admin/products/delete" method="post">
                            <input type="hidden" name="id" value="${producto.id}">
                            <div class="d-grid gap-2 d-md-flex justify-content-md-center">
                                <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-light px-4">
                                    Cancelar
                                </a>
                                <button type="submit" class="btn btn-danger px-4">
                                    Confirmar Eliminar
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

<%@ include file="../layout/footer.jsp" %>