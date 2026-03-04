package com.ecommerce.servlet.admin;


import com.ecommerce.dao.CategoriaDAO;
import com.ecommerce.dao.ProductoDAO;
import com.ecommerce.model.ProductoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet(urlPatterns = { "/admin/products/edit", "/admin/products/update" })
public class AdminProductoEditarServlet extends HttpServlet {

    private ProductoDAO productoDAO;
    private CategoriaDAO categoriaDAO;

    @Override
    public void init() throws ServletException {
        productoDAO = new ProductoDAO();
        categoriaDAO = new CategoriaDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        try {
            int id = Integer.parseInt(idStr);
            ProductoDTO p = productoDAO.findById(id);

            if (p != null) {
                request.setAttribute("producto", p);
                request.setAttribute("categorias", categoriaDAO.findAll());
                request.setAttribute("modoEditar", true);
                request.getRequestDispatcher("/WEB-INF/views/admin/productos/formulario.jsp").forward(request,
                        response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/products?error=Producto no encontrado");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/products?error=ID de producto inválido");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id");
        String codigo = request.getParameter("codigo");
        String nombre = request.getParameter("nombre_producto");
        String descripcion = request.getParameter("descripcion");
        String precioStr = request.getParameter("precio");
        String stockStr = request.getParameter("stock");
        String categoriaIdStr = request.getParameter("categoria_id");
        String imagenUrl = request.getParameter("imagen_url");
        boolean isActive = request.getParameter("is_active") != null;

        String errorMsg = null;
        int id = 0;

        try {
            id = Integer.parseInt(idStr);
            if (nombre == null || nombre.trim().isEmpty())
                throw new IllegalArgumentException("El nombre es obligatorio");
            if (precioStr == null || precioStr.trim().isEmpty())
                throw new IllegalArgumentException("El precio es obligatorio");

            BigDecimal precio = new BigDecimal(precioStr);
            if (precio.compareTo(BigDecimal.ZERO) <= 0)
                throw new IllegalArgumentException("El precio debe ser mayor a 0");

            int stock = Integer.parseInt(stockStr);
            if (stock < 0)
                throw new IllegalArgumentException("El stock no puede ser negativo");

            int categoriaId = Integer.parseInt(categoriaIdStr);

            // Validación 1: Código no duplicado (excluyendo el producto actual)
            if (codigo != null && !codigo.trim().isEmpty()) {
                if (productoDAO.existeCodigo(codigo, id)) {
                    throw new IllegalArgumentException("El código '" + codigo + "' ya está en uso");
                }
            }

            // Validación 2: Categoría existe
            if (categoriaDAO.findById(categoriaId) == null) {
                throw new IllegalArgumentException("La categoría seleccionada no existe");
            }

            // Validación 3: URL válida
            if (imagenUrl != null && !imagenUrl.trim().isEmpty()) {
                try {
                    new java.net.URL(imagenUrl);
                } catch (java.net.MalformedURLException e) {
                    throw new IllegalArgumentException("La URL de la imagen no es válida");
                }
            }

            ProductoDTO p = new ProductoDTO(id, categoriaId, codigo, nombre, descripcion, precio, stock, imagenUrl, isActive);

            if (productoDAO.update(p)) {
                response.sendRedirect(request.getContextPath() + "/admin/products?msg=updated");
                return;
            } else {
                errorMsg = "Error al actualizar el producto en la base de datos.";
            }
        } catch (NumberFormatException e) {
            errorMsg = "Verifique los formatos numéricos (ID, precio, stock).";
        } catch (IllegalArgumentException e) {
            errorMsg = e.getMessage();
        } catch (Exception e) {
            errorMsg = "Ocurrió un error inesperado al procesar el formulario.";
            e.printStackTrace();
        }

        // En caso de error, recargamos el form
        ProductoDTO pError = new ProductoDTO();
        pError.setId(id);
        pError.setCodigo(codigo);
        pError.setNombreProducto(nombre);
        pError.setDescripcion(descripcion);
        pError.setImagenUrl(imagenUrl);
        pError.setActive(isActive);
        try {
            pError.setPrecio(new BigDecimal(precioStr));
        } catch (Exception ignored) {
        }
        try {
            pError.setStock(Integer.parseInt(stockStr));
        } catch (Exception ignored) {
        }
        try {
            pError.setCategoriaId(Integer.parseInt(categoriaIdStr));
        } catch (Exception ignored) {
        }

        request.setAttribute("error", errorMsg);
        request.setAttribute("producto", pError);
        request.setAttribute("categorias", categoriaDAO.findAll());
        request.setAttribute("modoEditar", true);
        request.getRequestDispatcher("/WEB-INF/views/admin/productos/formulario.jsp").forward(request, response);
    }
}
