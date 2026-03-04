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

@WebServlet("/admin/products/new")
public class AdminProductoNuevoServlet extends HttpServlet {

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
        request.setAttribute("categorias", categoriaDAO.findAll());
        request.setAttribute("modoEditar", false);
        request.getRequestDispatcher("/WEB-INF/views/admin/productos/formulario.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String codigo = request.getParameter("codigo");
        String nombre = request.getParameter("nombre_producto");
        String descripcion = request.getParameter("descripcion");
        String precioStr = request.getParameter("precio");
        String stockStr = request.getParameter("stock");
        String categoriaIdStr = request.getParameter("categoria_id");
        String imagenUrl = request.getParameter("imagen_url");
        boolean isActive = request.getParameter("is_active") != null;

        String errorMsg = null;


        try {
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


            // 1. Validar que el código no esté duplicado
            if (codigo != null && !codigo.trim().isEmpty()) {
                if (productoDAO.existeCodigo(codigo, null)) {
                    throw new IllegalArgumentException("El código '" + codigo + "' ya está en uso");
                }
            }

            // 2. Validar que la categoría exista
            if (categoriaDAO.findById(categoriaId) == null) {
                throw new IllegalArgumentException("La categoría seleccionada no existe");
            }

            // 3. Validar formato de URL (opcional pero recomendado)
            if (imagenUrl != null && !imagenUrl.trim().isEmpty()) {
                try {
                    new java.net.URL(imagenUrl);
                } catch (java.net.MalformedURLException e) {
                    throw new IllegalArgumentException("La URL de la imagen no es válida");
                }
            }

            ProductoDTO p = new ProductoDTO(0, categoriaId, codigo, nombre, descripcion, precio, stock, imagenUrl, isActive);

            if (productoDAO.insert(p)) {
                response.sendRedirect(request.getContextPath() + "/admin/products?msg=created");
                return;
            } else {
                errorMsg = "Error al guardar el producto en la base de datos.";
            }
        } catch (NumberFormatException e) {
            errorMsg = "Verifique los formatos numéricos de precio y stock.";
        } catch (IllegalArgumentException e) {
            errorMsg = e.getMessage();
        } catch (Exception e) {
            errorMsg = "Ocurrió un error inesperado al procesar el formulario.";
            e.printStackTrace();
        }

        // Si hay error, recargamos el form con los datos ingresados
        request.setAttribute("error", errorMsg);
        request.setAttribute("categorias", categoriaDAO.findAll());
        request.setAttribute("modoEditar", false);

        // Retornar los datos para que el usuario no tenga que volver a tipear
        ProductoDTO pError = new ProductoDTO();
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

        request.setAttribute("producto", pError);
        request.getRequestDispatcher("/WEB-INF/views/admin/productos/formulario.jsp").forward(request, response);
    }
}
