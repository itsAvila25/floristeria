# 🌹 Floristería La Tata
## Sistema Automatizado de Compras, Ventas e Inventario

### 🌟 Introducción
**Floristería La Tata** es un negocio familiar tradicional ubicado en **Girardota, Antioquia**, dedicado a la preparación y venta de arreglos florales para todo tipo de festividades y ocasiones especiales.

Antes de la implementación de este sistema, la gestión de inventario de insumos (flores, bases, cintas, globos, follajes) y el control de las compras y ventas se realizaban de manera manual en cuadernos o mediante hojas de cálculo rudimentarias en Excel. Esta falta de automatización dificultaba conocer el stock en tiempo real, calcular pérdidas de materia prima o gestionar con precisión pedidos personalizados y despachos.

El **Sistema de Automatización de Floristería La Tata** es una solución tecnológica integral multiplataforma (Web y Móvil) diseñada para digitalizar, optimizar y automatizar por completo el control de inventario, compras a proveedores, historial de pérdidas, ventas de arreglos (estándar y personalizados), facturación y despachos.

---

### Características del Sistema

El ecosistema digital está conformado por tres componentes: el **Portal Web del Cliente**, el **Panel de Administración Administrativo (Backoffice)**, y una **API REST para Integración Móvil (Flutter)**.

#### 1. Portal de Clientes (Web)
* **Catálogo en Línea**: Visualización de arreglos florales estándar clasificados por categorías (románticos, cumpleaños, grados, fúnebres, etc.).
* **Creador de Arreglos Personalizados**: Permite a los clientes diseñar su propio arreglo seleccionando insumos (flores, color, tipo de base, follajes, globos y adicionales) en tiempo real.
* **Carrito de Compras Interactivo**: Soporte completo para agregar productos estándar y personalizados, modificar unidades y consolidar la compra.
* **Módulo de PQRS**: Formulario directo para que los clientes envíen Peticiones, Quejas, Reclamos y Sugerencias de manera digital.
* **Perfil de Usuario**: Gestión de información de contacto y seguimiento del estado de los pedidos realizados.

#### 2. Panel de Administración (Backoffice - AdminLTE)
* **Dashboard de Métricas**: Indicadores del negocio, control de ventas, compras del mes, pedidos pendientes e insumos con stock crítico.
* **Roles y Permisos (RBAC)**: Gestión de acceso granular basado en roles (utilizando `Spatie Laravel Permission`) para proteger los módulos del sistema.
* **Gestión de Compras y Abastecimiento**:
  * Registro de compras de materias primas a proveedores seleccionados.
  * Carga dinámica de insumos en base a la categoría y el proveedor.
  * **Anulación Segura de Compras**: Permite revertir compras disminuyendo el stock agregado, siempre y cuando no se hayan consumido dichos insumos en ventas, evitando inventarios negativos.
* **Control Inteligente de Inventario (Insumos)**:
  * Registro de insumos con stock, costo unitario, color e imágenes.
  * **Módulo de Registro de Pérdidas**: Control y auditoría de desperdicios o daños de insumos (flores marchitas, bases rotas, envolturas dañadas) con cálculo automático del costo financiero de la pérdida (`Costo Pérdida = Cantidad x Costo Unitario`).
* **Flujo Automatizado de Pedidos y Stock**:
  * Control del ciclo de vida del pedido (`Nuevo` ➔ `Preparación` ➔ `En camino` ➔ `Entregado` / `Rechazado`).
  * **Deducción de Stock Automatizada**: Al pasar un pedido al estado de **`Preparación`**, el sistema deduce automáticamente los insumos consumidos:
    * *Arreglos estándar*: Multiplica los requerimientos de la Ficha Técnica (Bill of Materials) del producto por las unidades ordenadas y los resta del inventario de insumos.
    * *Arreglos personalizados*: Decodifica la selección guardada en formato JSON (`opciones`) y descuenta los insumos específicos seleccionados por el cliente.
* **Gestión de Envíos y Entregas**: Registro de despachos, asignación de domiciliarios y registro del motivo de rechazo en caso de problemas.
* **Exportación de Reportes**: Generación automática de planillas en Excel (XLSX) y reportes listos para imprimir en PDF de Proveedores, Insumos, Pérdidas, Compras y Pedidos.

#### 3. API REST (Flutter Integration)
* Rutas y controladores API protegidos mediante tokens de seguridad (`Laravel Sanctum`) para alimentar la aplicación móvil en Flutter de administradores y clientes:
  * Inicio de sesión de usuarios desde el móvil.
  * Monitoreo y consulta del inventario de insumos en tiempo real.
  * Registro de compras a proveedores desde dispositivos móviles.
  * Aceptación, rechazo y consulta detallada de pedidos y sus estados.

---

### 🛠️ Stack Tecnológico

* **Backend**: Laravel 10.x (PHP 8.1)
* **Frontend del Administrador**: Laravel Blade + Livewire 3.x (componentes interactivos reactivos) + AdminLTE 3.x.
* **Base de Datos**: PostgreSQL administrado mediante Supabase.
* **Maquetación y Estilos**: TailwindCSS 3.x + PostCSS + Vite (compilador de assets).
* **Seguridad y Control**: Spatie Laravel Permission & Laravel Sanctum (Tokens de API).
* **Reportería**: Barryvdh Laravel DomPDF (PDF) & Maatwebsite Excel 3.1 (Excel XLSX).
* **Despliegue**: Contenedores Docker para ejecución continua en Render.

---

### 📂 Arquitectura del Modelo de Datos (Esquema Clave)

* **`insumos`**: Contiene las materias primas individuales con su stock disponible (`cantidad_insumo`), costo unitario, color y estado de activación.
* **`productos`**: Catálogo de arreglos florales listos para la venta.
* **`insumos_producto`**: Tabla de Ficha Técnica / Bill of Materials (BOM) que define qué insumos y en qué cantidad (`cantidad_usada`) se requieren para fabricar un producto.
* **`pedidos`**: Registro de órdenes con su información de envío y estado de entrega.
* **`detalle`**: Detalla qué productos o personalizaciones (`opciones` guardadas como JSON) componen cada orden de compra.
* **`compras`** y **`detalle_compras_v2`**: Registro de entrada de mercancía e incremento de stock de insumos.
* **`historial_perdidas`**: Historial de mermas e insumos descartados con costos asociados.
* **`pqrs`**: Peticiones, quejas, reclamos y sugerencias vinculados a clientes.

---

### 🔧 Instrucciones de Instalación Local

#### Requisitos del Sistema:
* PHP >= 8.1
* Composer
* Node.js & NPM
* Servidor de base de datos relacional (PostgreSQL o MySQL)

#### Pasos para la Instalación:

1. **Clonar el proyecto**:
   ```bash
   git clone <url-del-repositorio>
   cd floristeria2
   ```

2. **Instalar dependencias de PHP**:
   ```bash
   composer install
   ```

3. **Instalar dependencias de JavaScript**:
   ```bash
   npm install
   ```

4. **Configurar el Entorno**:
   Copie el archivo `.env.example` y cree su archivo de entorno local `.env`:
   ```bash
   cp .env.example .env
   ```
   Abra `.env` y configure sus variables de conexión a la base de datos (por ejemplo, Supabase PostgreSQL):
   ```env
   DB_CONNECTION=pgsql
   DB_HOST=db.xcgryuijldgdctiznfrm.supabase.co
   DB_PORT=5432
   DB_DATABASE=postgres
   DB_USERNAME=postgres
   DB_PASSWORD=tu_password_aqui
   ```

5. **Generar la clave única de la aplicación**:
   ```bash
   php artisan key:generate
   ```

6. **Ejecutar migraciones y poblar la base de datos (Seeders)**:
   ```bash
   php artisan migrate --seed
   ```

7. **Iniciar el Entorno de Desarrollo**:
   En dos terminales separadas, ejecute:
   ```bash
   php artisan serve
   ```
   y
   ```bash
   npm run dev
   ```

---

### 🚀 Despliegue en Producción (Render + Supabase)

El proyecto incluye soporte nativo para despliegue automatizado:
1. **Base de Datos**: Servidor de base de datos PostgreSQL activo en la plataforma cloud **Supabase**.
2. **Servidor Web / Aplicación**: Ejecutándose en **Render** como un *Web Service* basado en el `Dockerfile` y `Procfile` del repositorio.
3. Al desplegarse en Render, la construcción ejecuta de forma automática:
   ```bash
   php artisan migrate --force
   php artisan db:seed --force
   ```
   *(Consulte los manuales técnicos detallados en [DEPLOY_SUPABASE.md](file:///Users/sgutieav/Documents/floristeria/floristeria2/DEPLOY_SUPABASE.md) y [DEPLOY.md](file:///Users/sgutieav/Documents/floristeria/floristeria2/DEPLOY.md) para más información).*
