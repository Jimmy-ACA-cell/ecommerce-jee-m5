package com.ecommerce.servlet.admin;


import com.ecommerce.dao.ProductoDAO;
import com.ecommerce.model.ProductoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/products/delete")
public class AdminProductoEliminarServlet extends HttpServlet {

    private ProductoDAO productoDAO;

    @Override
    public void init() throws ServletException {
        productoDAO = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // GET muestra la confirmación
        String idStr = request.getParameter("id");
        try {
            int id = Integer.parseInt(idStr);
            ProductoDTO p = productoDAO.findById(id);
            if (p != null) {
                request.setAttribute("producto", p);
                request.getRequestDispatcher("/WEB-INF/views/admin/productos/confirmarEliminar.jsp").forward(request,
                        response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/products?error=Producto no encontrado");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/products?error=ID inválido");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        try {
            int id = Integer.parseInt(idStr);
            if (productoDAO.delete(id)) {
                response.sendRedirect(request.getContextPath() + "/admin/products?msg=deleted");
            } else {
                response.sendRedirect(request.getContextPath()
                        + "/admin/products?error=No se pudo eliminar el producto (puede tener pedidos asociados)");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/products?error=ID inválido");
        }
    }
}
