<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Panel de Administración - Sello de Autor</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
        <!-- Custom CSS -->
        <style>
            .navbar-custom {
                background-color: #212529;
            }

            .bg-overlay {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                z-index: -1;
                background-color: #f8f9fa;
            }

            /* Ajuste margen para navbar fixed */
            body {
                padding-top: 80px;
            }
        </style>
    </head>

    <body>
        <div class="bg-overlay"></div>

        <header>
            <nav class="navbar navbar-expand-lg navbar-dark navbar-custom fixed-top">
                <div class="container">
                    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/admin/products">
                        <strong>Sello de Autor,</strong> Panel Admin
                    </a>
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
                        <span class="navbar-toggler-icon"></span>
                    </button>

                    <div class="collapse navbar-collapse" id="navMenu">
                        <ul class="navbar-nav ms-auto align-items-center">
                            <li class="nav-item me-3">
                                <a class="nav-link"
                                    href="${pageContext.request.contextPath}/admin/products">Catálogo</a>
                            </li>
                            <li class="nav-item">
                                <a class="btn btn-outline-light btn-sm" href="#">Cerrar Sesión</a>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
        </header>

        <main class="container py-4">