# Fiebre de Camiseta - Backend Spring Boot

Backend de la aplicación de tienda virtual de camisetas de fútbol, desarrollado con Spring Boot 3.3.1.

## 🚀 Tecnologías Utilizadas

- **Spring Boot 3.3.1** - Framework Java para aplicaciones empresariales
- **Java 17** - Lenguaje de programación
- **Spring Data JPA** - Persistencia de datos
- **Spring Security** - Seguridad y autenticación con JWT
- **Spring Validation** - Validación de datos
- **JWT (JSON Web Tokens)** - Autenticación stateless con refresh tokens
- **H2 Database** - Base de datos en memoria (desarrollo)
- **Oracle Database** - Base de datos relacional (producción)
- **Swagger/OpenAPI 2.3.0** - Documentación interactiva de API REST
- **Lombok** - Reducción de código boilerplate
- **JUnit 5 + Mockito** - Testing unitario
- **BCrypt** - Encriptación de contraseñas

## 📋 Requisitos Previos

- Java 17 o superior
- Maven 3.6+
- Oracle Database 11g+ (opcional, para producción)
- IDE recomendado: IntelliJ IDEA o Eclipse

## 🛠️ Instalación

1. Clonar el repositorio o navegar a la carpeta del backend:
```bash
cd backend
```

2. Configurar la base de datos:

### Opción A: Usar H2 (Base de datos en memoria - Recomendado para desarrollo)

El proyecto está configurado para usar H2 por defecto. No requiere configuración adicional.

### Opción B: Usar Oracle Database

1. Editar `src/main/resources/application.properties`:
```properties
spring.datasource.url=jdbc:oracle:thin:@localhost:1521:XE
spring.datasource.username=TU_USUARIO
spring.datasource.password=TU_CONTRASEÑA
spring.datasource.driver-class-name=oracle.jdbc.OracleDriver
spring.jpa.database-platform=org.hibernate.dialect.OracleDialect
```

2. Ejecutar el script SQL:
   - `schema.sql` - Crear estructura completa de la base de datos

3. Compilar el proyecto:
```bash
mvn clean install
```

## ▶️ Ejecución

### Modo Desarrollo (H2)

```bash
# Windows
INICIAR_BACKEND.bat

# Linux/Mac
mvn spring-boot:run
```

El backend estará disponible en `http://localhost:8081`

### Establecer Contraseña de Administrador

Para establecer o cambiar la contraseña del administrador:

```bash
# Windows
ESTABLECER_PASSWORD_ADMIN.bat

# PowerShell
.\ESTABLECER_PASSWORD_ADMIN.ps1
```

## 📚 Documentación de API

Una vez que el servidor esté ejecutándose, puedes acceder a la documentación interactiva de Swagger:

- **Swagger UI:** http://localhost:8081/swagger-ui.html
- **OpenAPI JSON:** http://localhost:8081/v3/api-docs

## 🔑 Autenticación y Seguridad

### JWT (JSON Web Tokens)

El sistema utiliza autenticación stateless con JWT:

- **Login:** `POST /api/auth/login` - Retorna `accessToken` y `refreshToken`
- **Refresh Token:** `POST /api/auth/refresh` - Renueva el access token
- **Tokens almacenados:** En localStorage del frontend
- **Expiración:** Access token (configurable), Refresh token (más largo)

### Roles Disponibles

- **CLIENTE:** Usuario estándar, puede comprar productos
- **VENDEDOR:** Puede gestionar productos y órdenes (no puede eliminar)
- **SUPER_ADMIN:** Acceso completo al sistema

### Credenciales de Prueba

#### Usuario Administrador
- **Email:** `admin@tienda.com`
- **Contraseña:** `admin123` (o la configurada con el script)
- **Rol:** `SUPER_ADMIN`

#### Crear Usuarios Adicionales

Puedes crear usuarios adicionales mediante:
- **API REST:** `POST /api/usuarios/registro`
- **Swagger UI:** http://localhost:8081/swagger-ui.html

## 📡 Endpoints Principales

### Autenticación
- `POST /api/auth/login` - Iniciar sesión (retorna JWT)
- `POST /api/auth/refresh` - Renovar access token
- `POST /api/auth/reset-password` - Resetear contraseña

### Usuarios
- `GET /api/usuarios` - Listar todos los usuarios
- `GET /api/usuarios/paginated` - Listar usuarios con paginación y filtros
- `GET /api/usuarios/{id}` - Obtener usuario por ID
- `POST /api/usuarios/registro` - Registrar nuevo usuario (público)
- `PUT /api/usuarios/{id}` - Actualizar usuario
- `PUT /api/usuarios/{id}/role` - Cambiar rol de usuario (solo SUPER_ADMIN)
- `DELETE /api/usuarios/{id}` - Eliminar usuario (solo SUPER_ADMIN)

### Productos
- `GET /api/productos` - Listar todos los productos (público)
- `GET /api/productos/paginated` - Listar productos con paginación y filtros
- `GET /api/productos/{id}` - Obtener producto por ID (público)
- `POST /api/productos` - Crear nuevo producto (SUPER_ADMIN o VENDEDOR)
- `POST /api/productos/subir` - Subir imagen de producto
- `PUT /api/productos/{id}` - Actualizar producto (SUPER_ADMIN o VENDEDOR)
- `DELETE /api/productos/{id}` - Eliminar producto (solo SUPER_ADMIN)
- `GET /api/productos/stock-less-than/{stock}` - Productos con stock bajo

### Carrito
- `GET /api/carrito` - Obtener carrito del usuario autenticado
- `GET /api/carrito/total` - Obtener total del carrito
- `POST /api/carrito/agregar` - Agregar producto al carrito
- `PUT /api/carrito/{itemId}/cantidad` - Actualizar cantidad de item
- `DELETE /api/carrito/{itemId}` - Eliminar item del carrito
- `DELETE /api/carrito/limpiar` - Limpiar carrito completo

### Órdenes
- `GET /api/ordenes` - Listar órdenes (requiere autenticación)
- `GET /api/ordenes/paginated` - Listar órdenes con paginación y filtros
- `GET /api/ordenes/{id}` - Obtener orden por ID
- `GET /api/ordenes/mis-ordenes` - Órdenes del usuario autenticado
- `GET /api/ordenes/status/{status}` - Filtrar órdenes por estado
- `POST /api/ordenes/crear-desde-carrito` - Crear orden desde carrito
- `POST /api/ordenes/crear-directa` - Crear orden directa
- `PUT /api/ordenes/{id}/estado` - Actualizar estado de orden (SUPER_ADMIN o VENDEDOR)

**Estados de orden:** PENDIENTE, CONFIRMADA, ENVIADA, ENTREGADA, CANCELADA

### Dashboard (Solo SUPER_ADMIN)
- `GET /api/dashboard/stats` - Estadísticas generales del sistema

### Versionado de APIs

Todos los endpoints soportan versionado:
- `/api/...` - Versión actual
- `/api/v1/...` - Versión 1 (compatibilidad)

## 🏗️ Estructura del Proyecto

```
backend/
├── src/
│   ├── main/
│   │   ├── java/com/fiebredecamiseta/backend/
│   │   │   ├── config/              # Configuraciones
│   │   │   │   ├── SecurityConfig.java          # Configuración de seguridad y JWT
│   │   │   │   ├── JwtAuthenticationFilter.java # Filtro de autenticación JWT
│   │   │   │   ├── SwaggerConfig.java           # Configuración de Swagger
│   │   │   │   ├── WebConfig.java               # Configuración CORS
│   │   │   │   ├── GlobalExceptionHandler.java  # Manejo global de excepciones
│   │   │   │   └── DataInitializer.java        # Inicialización de datos
│   │   │   ├── controllers/         # Controladores REST
│   │   │   │   ├── AuthController.java
│   │   │   │   ├── ProductoController.java
│   │   │   │   ├── UsuarioController.java
│   │   │   │   ├── CarritoController.java
│   │   │   │   ├── OrdenController.java
│   │   │   │   └── DashboardController.java
│   │   │   ├── models/              # Entidades JPA
│   │   │   │   ├── Usuario.java
│   │   │   │   ├── Producto.java
│   │   │   │   ├── Categoria.java
│   │   │   │   ├── CarritoItem.java
│   │   │   │   ├── Orden.java
│   │   │   │   └── OrdenItem.java
│   │   │   ├── repositories/        # Repositorios JPA
│   │   │   │   ├── UsuarioRepository.java
│   │   │   │   ├── ProductoRepository.java
│   │   │   │   ├── CarritoRepository.java
│   │   │   │   └── OrdenRepository.java
│   │   │   ├── services/            # Lógica de negocio
│   │   │   │   ├── UsuarioService.java
│   │   │   │   ├── ProductoService.java
│   │   │   │   ├── CarritoService.java
│   │   │   │   ├── OrdenService.java
│   │   │   │   └── DashboardService.java
│   │   │   └── util/                # Utilidades
│   │   │       ├── JwtTokenProvider.java    # Generación y validación de JWT
│   │   │       └── GeneratePasswordHash.java
│   │   └── resources/
│   │       ├── application.properties       # Configuración principal
│   │       ├── application-h2.properties    # Configuración H2
│   │       ├── schema.sql                   # Script SQL para Oracle
│   │       └── data.sql                     # Datos iniciales H2
│   └── test/
│       └── java/com/fiebredecamiseta/backend/
│           └── services/            # Tests unitarios
│               ├── ProductoServiceTest.java    (4 tests)
│               ├── UsuarioServiceTest.java     (3 tests)
│               ├── CarritoServiceTest.java    (8 tests)
│               ├── OrdenServiceTest.java      (8 tests)
│               ├── DashboardServiceTest.java  (1 test)
│               └── SecurityTest.java          (2 tests)
├── database/
│   └── oracle/                      # Scripts SQL para Oracle
│       ├── 00_drop_all.sql
│       └── generar_hash_bcrypt.java
├── schema.sql                       # Script SQL principal (para entrega)
├── pom.xml                          # Dependencias Maven
├── INICIAR_BACKEND.bat              # Script de inicio (Windows)
├── ESTABLECER_PASSWORD_ADMIN.bat    # Script para establecer password admin
├── ESTABLECER_PASSWORD_ADMIN.ps1    # Script PowerShell para password admin
└── README.md                        # Este archivo
```

## 🧪 Testing

Ejecutar tests unitarios:

```bash
mvn test
```

### Tests Implementados (26 tests - 100% cobertura)

- **ProductoServiceTest:** 4 tests
  - Listar productos
  - Guardar/Crear producto
  - Buscar producto por ID
  - Eliminar producto

- **UsuarioServiceTest:** 3 tests
  - Guardar/Crear usuario con encriptación de contraseña
  - Buscar usuario por ID
  - LoadUserByUsername (para Spring Security)

- **CarritoServiceTest:** 8 tests
  - Obtener carrito por usuario
  - Agregar al carrito (nuevo item)
  - Agregar al carrito (item existente)
  - Agregar al carrito (stock insuficiente)
  - Actualizar cantidad
  - Eliminar del carrito
  - Limpiar carrito
  - Obtener total de items

- **OrdenServiceTest:** 8 tests
  - Crear orden desde carrito
  - Crear orden desde carrito vacío
  - Listar todas las órdenes
  - Buscar orden por ID
  - Buscar órdenes por usuario
  - Actualizar estado de orden
  - Actualizar estado (orden no encontrada)
  - Filtrar órdenes por estado

- **DashboardServiceTest:** 1 test
  - Obtener estadísticas del dashboard

- **SecurityTest:** 2 tests
  - Endpoints públicos accesibles
  - Endpoints protegidos requieren autenticación

**Cobertura:** 100% en servicios principales

## 📦 Base de Datos

### Modelo de Datos

- **usuarios:** id, nombre, email, password (BCrypt), rol, estado, created_at
- **categorias:** id_categoria, nombre
- **productos:** id, nombre, descripcion, precio, stock, id_categoria, imagen_url, estado, created_at
- **carrito_items:** id, usuario_id, producto_id, cantidad
- **ordenes:** id, usuario_id, fecha_orden, estado, total, direccion_envio, telefono_contacto, notas
- **orden_items:** id, orden_id, producto_id, cantidad, precio_unitario, subtotal

### Datos Iniciales

El script `data.sql` (H2) incluye datos de prueba:
- 1 usuario administrador
- 5 categorías de productos
- Productos de ejemplo

## 🔒 Seguridad

- **JWT (JSON Web Tokens):** Autenticación stateless
- **Refresh Tokens:** Renovación automática de sesiones
- **BCrypt:** Encriptación de contraseñas
- **Spring Security:** Protección de endpoints por roles
- **CORS:** Configurado para permitir conexión desde frontend React
- **Validación:** Spring Validation en todos los endpoints
- **Session Management:** STATELESS (sin sesiones en servidor)

### Permisos por Rol

- **CLIENTE:**
  - Ver productos (GET)
  - Gestionar su propio carrito
  - Crear órdenes
  - Ver sus propias órdenes

- **VENDEDOR:**
  - Todo lo de CLIENTE
  - Crear/editar productos (no eliminar)
  - Ver todas las órdenes
  - Actualizar estados de órdenes

- **SUPER_ADMIN:**
  - Acceso completo
  - CRUD completo de productos y usuarios
  - Eliminar productos y usuarios
  - Acceso al dashboard administrativo

## 📝 Validaciones

### Usuarios
- Nombre: obligatorio, no vacío, máximo 50 caracteres
- Email: obligatorio, formato válido, único, máximo 100 caracteres
- Contraseña: obligatoria, mínimo 6 caracteres
- Rol: obligatorio (CLIENTE, VENDEDOR, SUPER_ADMIN)

### Productos
- Nombre: obligatorio, mínimo 3 caracteres, máximo 100
- Descripción: opcional, máximo 500 caracteres
- Precio: obligatorio, mayor o igual a 0
- Stock: obligatorio, mayor o igual a 0, solo enteros
- Categoría: obligatoria

### Carrito
- Validación de stock disponible
- Validación de usuario autenticado
- Validación de cantidad mayor a 0

## 🐛 Solución de Problemas

### Error: Puerto 8081 en uso

```bash
# Windows
netstat -ano | findstr :8081
taskkill /PID <PID> /F

# Linux/Mac
lsof -ti:8081 | xargs kill -9
```

### Error de conexión a Oracle

1. Verificar que Oracle esté ejecutándose
2. Verificar credenciales en `application.properties`
3. Verificar que el driver Oracle esté en el classpath
4. Ejecutar `schema.sql` para crear la estructura

### Error de autenticación JWT

1. Verificar que el token se esté enviando en el header `Authorization: Bearer <token>`
2. Verificar la configuración de JWT en `application.properties`
3. Verificar que el refresh token esté funcionando

### Error al subir imágenes

1. Verificar que la carpeta `uploads/` exista
2. Verificar permisos de escritura en la carpeta
3. Verificar configuración en `application.properties`

## 📄 Documentación Adicional

- **DOCUMENTO_ERS.md** - Especificación de Requisitos de Software
- **DOCUMENTO_APIS_INTEGRACION.md** - Documentación de APIs e integración
- **MANUAL_USUARIO.md** - Manual de usuario con pantallazos
- **COBERTURA_TESTING.md** - Documentación completa de testing
- **VERIFICACION_COMPLETA_RUBRICA.md** - Verificación de cumplimiento de rúbrica
- **GUION_PRESENTACION_VIDEO.md** - Guion para presentación en video

## 📄 Licencia

Este proyecto es parte de un trabajo académico para DuocUC.

## 👥 Autores

Equipo de desarrollo Fiebre de Camiseta

---

**Última actualización:** Diciembre 2024
