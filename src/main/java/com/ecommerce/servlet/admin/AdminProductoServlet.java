package com.ecommerce.servlet.admin;


import com.ecommerce.dao.CategoriaDAO;
import com.ecommerce.dao.ProductoDAO;
import com.ecommerce.model.CategoriaDTO;
import com.ecommerce.model.ProductoDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/products")
public class AdminProductoServlet extends HttpServlet {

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
        String query = request.getParameter("q");
        String catParam = request.getParameter("cat");

        Integer catId = null;
        if (catParam != null && !catParam.trim().isEmpty()) {
            try {
                catId = Integer.parseInt(catParam);
            } catch (NumberFormatException e) {
                // ignorar si no es un número
            }
        }

        List<ProductoDTO> productos = productoDAO.findAll(query, catId);
        List<CategoriaDTO> categorias = categoriaDAO.findAll();

        request.setAttribute("productos", productos);
        request.setAttribute("categorias", categorias);

        // Conservamos los parámetros de búsqueda para rellenar el formulario
        request.setAttribute("searchQ", query);
        request.setAttribute("searchCat", catId);

        request.getRequestDispatcher("/WEB-INF/views/admin/productos/lista.jsp").forward(request, response);
    }
}
