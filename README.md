
# E-Commerce - Sistema de Administración de Productos
## Módulo 5 - JEE (JSP + Servlets + DAO + MVC)

---

## Descripción del Proyecto

Sistema de administración de productos para un e-commerce de café y equipamiento. 
Implementa operaciones CRUD completas sobre productos con búsqueda, filtrado por categoría 
y validaciones robustas.

**Funcionalidades principales:**
- Listar productos con búsqueda y filtros
- Crear nuevos productos
- Editar productos existentes
- Eliminar productos con confirmación
- Mensajes de éxito/error
- Interfaz Bootstrap responsive

---

## Repositorio

**GitHub:** [https://github.com/Jimmy-ACA-cell/ecommerce-jee-m5](https://github.com/Jimmy-ACA-cell/ecommerce-jee-m5)


---

## Estructura del Proyecto

```
ecommerce-jee-m5/
│
├── sql/
│   ├── queries.sql         # consultas sql
│   ├── schema.sql          # Creación de tablas
│   └── seed.sql            # Datos de prueba
│
├── src/
│   ├── main/
│   │   ├── java/com/ecommerce/
│   │   │   ├── config/
│   │   │   │   └── DatabaseConnection.java
│   │   │   ├── dao/
│   │   │   │   ├── CategoriaDAO.java
│   │   │   │   └── ProductoDAO.java
│   │   │   ├── model/
│   │   │   │   ├── CategoriaDTO.java
│   │   │   │   └── ProductoDTO.java
│   │   │   └── servlet/admin/
│   │   │       ├── AdminProductoServlet.java
│   │   │       ├── AdminProductoNuevoServlet.java
│   │   │       ├── AdminProductoEditarServlet.java
│   │   │       └── AdminProductoEliminarServlet.java
│   │   │
│   │   ├── resources/
│   │   │   └── database.properties
│   │   │
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── views/
│   │       │   │     ├── admin/
│   │       │   │     │      ├── layout/
│   │       │   │     │      │    ├── header.jsp
│   │       │   │     │      │    └── footer.jsp
│   │       │   │     │      └── productos/
│   │       │   │     │           ├── lista.jsp
│   │       │   │     │           ├── formulario.jsp
│   │       │   │     │           └── confirmarEliminar.jsp 
│   │       │   │     │  
│   │       │   │     └── error.jsp 
│   │       │   │     
│   │       │   └── web.xml
│   │       │  
│   │       └── index.jsp
│   │
│   └── test/
│
└── pom.xml
```

---

## Instalación y Configuración

### 1️Requisitos Previos

- Java JDK 21 o superior
- Apache Tomcat 10.1 o superior
- MySQL 8.0 o superior
- Maven 3.8 o superior
- IDE (IntelliJ IDEA / Eclipse / VS Code)

### Configurar Base de Datos

**Paso 1: Crear la base de datos**

```sql
CREATE DATABASE IF NOT EXISTS ;
```

**Paso 2: Ejecutar scripts SQL**

```
sql/schema.sql
sql/seed.sql
```

**Paso 3: Verificar creación**
```sql

SELECT * FROM categorias;
-- Debería mostrar 5 categorías

SELECT * FROM productos;
-- Debería mostrar 8 productos
```

### Configurar Conexión a BD

**Crear archivo:** `src/main/resources/database.properties`

```properties
# Configuración de MySQL
db.url=jdbc:mysql://localhost:3306/ecommerce?useSSL=false&serverTimezone=UTC
db.user=root
db.password=password
db.driver=com.mysql.cj.jdbc.Driver
```

###  Compilar el Proyecto

```
Maven → Lifecycle →  clean package →  Run Maven Build
```

El archivo WAR se generará en: `target/ecommerce-jee-m5.war`

### Desplegar en Tomcat

**Copia manual**
```
copiar ecommerce-jee-m5.war 
a ../Tomcat/webapps/
```

### Acceder a la Aplicación

**URL principal:**
```
http://localhost:8080/ecommerce-jee-m5-1.0.0/admin/products
```


## Rutas del Sistema

### Productos (Admin)

| Método | Ruta | Descripción |
|--------|------|-------------|
| GET | `/admin/products` | Listar todos los productos |
| GET | `/admin/products?q=termo` | Buscar por nombre |
| GET | `/admin/products?cat=2` | Filtrar por categoría |
| GET | `/admin/products/new` | Mostrar formulario de creación |
| POST | `/admin/products/new` | Crear nuevo producto |
| GET | `/admin/products/edit?id=5` | Mostrar formulario de edición |
| POST | `/admin/products/update` | Actualizar producto |
| GET | `/admin/products/delete?id=5` | Confirmar eliminación |
| POST | `/admin/products/delete` | Eliminar producto |

---

## Datos de Prueba

### Categorías Precargadas
1. Máquinas
2. Molinos
3. Tostadoras
4. Accesorios
5. Café

### Productos
```
- **m1:** Máquina Espresso Pro 2 Grupos - $3,499,000
- **m2:** Molino Comercial 75mm - $499,900
- **t1:** Tostadora 5kg - $2,899,900
- **a1:** Tamper profesional 58mm - $39,990
- **a2:** Balanza de precisión 0.1g - $89,990
- **c1:** Café Especial - Colombia 1kg - $24,990
```


## Validaciones Implementadas

### Crear/Editar Producto
```
- Nombre del producto: **obligatorio**, máx 100 caracteres
- Categoría: **obligatoria**, debe existir en BD
- Precio: **obligatorio**, numérico, mayor a 0
- Stock: **obligatorio**, entero, no negativo
- Código: opcional, único si se proporciona
- URL de imagen: opcional, formato URL válido
```

### Eliminar Producto
```
- Confirmación antes de eliminar
- Verificación de ID existente
- Restricción si tiene pedidos asociados
```


## Pruebas Manuales

### Test 1: Crear producto
```
1. Ir a `/admin/products/new`
2. Completar formulario:
   - Código: `TEST1`
   - Nombre: `Producto de Prueba`
   - Categoría: Accesorios
   - Precio: `15000`
   - Stock: `10`
3. Clic en "Crear Producto"
4. Verificar mensaje: "Producto creado exitosamente"
```

### Test 2: Buscar producto
```
1. Ir a `/admin/products`
2. En campo de búsqueda escribir: `Espresso`
3. Clic en "Filtrar"
4. Verificar que aparece "Máquina Espresso Pro 2 Grupos"
```
### Test 3: Editar producto
```
1. Clic en icono de editar (lápiz) del producto TEST1
2. Cambiar precio a: `18000`
3. Guardar cambios
4. Verificar mensaje: "Producto actualizado exitosamente"
5. Verificar nuevo precio en lista
```
### Test 4: Eliminar producto
```
1. Clic en icono de eliminar (basura) del producto TEST1
2. Confirmar eliminación
3. Verificar mensaje: "Producto eliminado correctamente"
4. Verificar que no aparece en la lista
```
## Autor

**Jimmy**
- GitHub: [@Jimmy-ACA-cell](https://github.com/Jimmy-ACA-cell)

