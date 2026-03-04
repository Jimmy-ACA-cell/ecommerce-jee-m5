<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="es">

    <head>
        <meta charset="UTF-8">
        <title>Error del Sistema</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
        <style>
            body {
                background-color: #f8f9fa;
                display: flex;
                align-items: center;
                justify-content: center;
                height: 100vh;
            }
        </style>
    </head>

    <body>
        <div class="container text-center">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <i class="fas fa-exclamation-circle fa-5x text-warning mb-4"></i>
                    <h2 class="display-5 fw-bold text-dark">Algo salió mal</h2>
                    <p class="lead text-muted mb-4">La página que buscas no existe o ha ocurrido un error interno en el
                        servidor.</p>
                    <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-primary btn-lg px-4">
                        <i class="fas fa-home"></i> Volver al Catálogo
                    </a>
                </div>
            </div>
        </div>
    </body>

    </html>