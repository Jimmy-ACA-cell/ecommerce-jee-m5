package com.ecommerce.dao;

import com.ecommerce.config.DatabaseConnection;
import com.ecommerce.model.ProductoDTO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductoDAO {

    public List<ProductoDTO> findAll() {
        return findAll(null, null);
    }

    public List<ProductoDTO> findAll(String searchBusqueda, Integer categoriaIdFiltro) {
        List<ProductoDTO> productos = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT p.*, c.nombre_categoria " +
                        "FROM productos p " +
                        "LEFT JOIN categorias c ON p.categoria_id = c.id " +
                        "WHERE 1=1");

        if (searchBusqueda != null && !searchBusqueda.trim().isEmpty()) {
            sql.append(" AND p.nombre_producto LIKE ?");
        }
        if (categoriaIdFiltro != null && categoriaIdFiltro > 0) {
            sql.append(" AND p.categoria_id = ?");
        }
        sql.append(" ORDER BY p.id DESC");

        try (Connection connection = DatabaseConnection.getInstance().getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql.toString())) {

            int paramIndex = 1;
            if (searchBusqueda != null && !searchBusqueda.trim().isEmpty()) {
                stmt.setString(paramIndex++, "%" + searchBusqueda.trim() + "%");
            }
            if (categoriaIdFiltro != null && categoriaIdFiltro > 0) {
                stmt.setInt(paramIndex++, categoriaIdFiltro);
            }

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    productos.add(mapResultSetToProducto(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return productos;
    }

    public ProductoDTO findById(int id) {
        String sql = "SELECT p.*, c.nombre_categoria FROM productos p " +
                "LEFT JOIN categorias c ON p.categoria_id = c.id WHERE p.id = ?";
        ProductoDTO p = null;

        try (Connection connection = DatabaseConnection.getInstance().getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    p = mapResultSetToProducto(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return p;
    }

    public boolean insert(ProductoDTO p) {
        String sql = "INSERT INTO productos (categoria_id, codigo, nombre_producto, descripcion, precio, stock, imagen_url, is_active) "
                +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = DatabaseConnection.getInstance().getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setInt(1, p.getCategoriaId());
            stmt.setString(2, p.getCodigo());
            stmt.setString(3, p.getNombreProducto());
            stmt.setString(4, p.getDescripcion());
            stmt.setBigDecimal(5, p.getPrecio());
            stmt.setInt(6, p.getStock());
            stmt.setString(7, p.getImagenUrl());
            stmt.setBoolean(8, p.isActive());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(ProductoDTO p) {
        String sql = "UPDATE productos SET categoria_id=?, codigo=?, nombre_producto=?, descripcion=?, " +
                "precio=?, stock=?, imagen_url=?, is_active=? WHERE id=?";

        try (Connection connection = DatabaseConnection.getInstance().getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setInt(1, p.getCategoriaId());
            stmt.setString(2, p.getCodigo());
            stmt.setString(3, p.getNombreProducto());
            stmt.setString(4, p.getDescripcion());
            stmt.setBigDecimal(5, p.getPrecio());
            stmt.setInt(6, p.getStock());
            stmt.setString(7, p.getImagenUrl());
            stmt.setBoolean(8, p.isActive());
            stmt.setInt(9, p.getId());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM productos WHERE id = ?";

        try (Connection connection = DatabaseConnection.getInstance().getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private ProductoDTO mapResultSetToProducto(ResultSet rs) throws SQLException {
        ProductoDTO p = new ProductoDTO();
        p.setId(rs.getInt("id"));
        p.setCategoriaId(rs.getInt("categoria_id"));
        p.setCodigo(rs.getString("codigo"));
        p.setNombreProducto(rs.getString("nombre_producto"));
        p.setDescripcion(rs.getString("descripcion"));
        p.setPrecio(rs.getBigDecimal("precio"));
        p.setStock(rs.getInt("stock"));
        p.setImagenUrl(rs.getString("imagen_url"));
        p.setActive(rs.getBoolean("is_active"));
        // Campo adicional útil para vistas
        p.setCategoriaNombre(rs.getString("nombre_categoria"));
        return p;
    }

    /**
     * Verifica si existe un producto con el código dado
     * @param codigo Código a verificar
     * @param idExcluir ID del producto a excluir (para edición), null si es creación
     * @return true si el código ya existe
     */
    public boolean existeCodigo(String codigo, Integer idExcluir) {
        if (codigo == null || codigo.trim().isEmpty()) {
            return false;
        }

        String sql = "SELECT COUNT(*) FROM productos WHERE codigo = ?";
        if (idExcluir != null) {
            sql += " AND id != ?";
        }

        try (Connection connection = DatabaseConnection.getInstance().getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setString(1, codigo.trim());
            if (idExcluir != null) {
                stmt.setInt(2, idExcluir);
            }

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
