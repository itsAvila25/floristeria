# 🚀 Guía de Despliegue - Floristeria Laravel + Supabase

## 📋 Configuración de Supabase

### 1. **Configurar Base de Datos en Supabase**
1. Ve a [Supabase Dashboard](https://supabase.com/dashboard)
2. Selecciona tu proyecto: `xcgryuijldgdctiznfrm`
3. Ve a **Settings** → **Database**
4. Copia la **Connection string** (la necesitarás)

### 2. **Obtener Credenciales de Supabase**
En Supabase Dashboard → **Settings** → **Database**:

```env
# Tu configuración actual:
Project URL: https://xcgryuijldgdctiznfrm.supabase.co
API Key: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhjZ3J5dWlqbGRnZGN0aXpuZnJtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk2MTUzNTUsImV4cCI6MjA3NTE5MTM1NX0.DRcMcIZ0Pm5mj1NZjltn03TCQpTeJaEUh8KW8J5yzNE

# Credenciales de base de datos (necesitas obtenerlas):
DB_HOST=db.xcgryuijldgdctiznfrm.supabase.co
DB_PORT=5432
DB_DATABASE=postgres
DB_USERNAME=postgres
DB_PASSWORD=[TU_PASSWORD_DE_SUPABASE]
```

## 🚀 Pasos para Desplegar en Render

### 1. **Subir código a GitHub**
```bash
git add .
git commit -m "Configurar para Supabase"
git push origin main
```

### 2. **Crear Web Service en Render**
1. Ve a [Render Dashboard](https://dashboard.render.com)
2. Click "New +" → "Web Service"
3. Conecta tu repositorio de GitHub
4. Configura:
   - **Name**: `floristeria-app`
   - **Runtime**: `Docker`
   - **Build Command**: (vacío)
   - **Start Command**: (vacío)

### 3. **Configurar Variables de Entorno en Render**
En el Web Service, ve a "Environment" y agrega:

```env
APP_NAME=Floristeria
APP_ENV=production
APP_DEBUG=false
APP_URL=https://tu-app.onrender.com

# Base de datos Supabase
DB_CONNECTION=pgsql
DB_HOST=db.xcgryuijldgdctiznfrm.supabase.co
DB_PORT=5432
DB_DATABASE=postgres
DB_USERNAME=postgres
DB_PASSWORD=[TU_PASSWORD_DE_SUPABASE]

# Otras variables
CACHE_DRIVER=file
SESSION_DRIVER=file
QUEUE_CONNECTION=sync
LOG_CHANNEL=stack
LOG_LEVEL=debug

# Supabase API (opcional para futuras funcionalidades)
SUPABASE_URL=https://xcgryuijldgdctiznfrm.supabase.co
SUPABASE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhjZ3J5dWlqbGRnZGN0aXpuZnJtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk2MTUzNTUsImV4cCI6MjA3NTE5MTM1NX0.DRcMcIZ0Pm5mj1NZjltn03TCQpTeJaEUh8KW8J5yzNE
```

## 🔧 Obtener Password de Supabase

### **Método 1: Desde Supabase Dashboard**
1. Ve a **Settings** → **Database**
2. Busca la sección **Connection string**
3. Copia la contraseña del string de conexión

### **Método 2: Resetear Password**
1. Ve a **Settings** → **Database**
2. Click **Reset database password**
3. Copia la nueva contraseña

## 📊 Verificar Migraciones y Seeders

### **Después del despliegue:**
El Dockerfile está configurado para ejecutar automáticamente:
```bash
php artisan migrate --force
php artisan db:seed --force
```

### **Si necesitas ejecutar manualmente:**
1. Ve a Render Dashboard → **Shell**
2. Ejecuta:
```bash
php artisan migrate --force
php artisan db:seed --force
```

## 🎯 URLs del Proyecto

- **App**: `https://tu-app.onrender.com`
- **Admin**: `https://tu-app.onrender.com/admin/inicio`
- **Supabase**: `https://xcgryuijldgdctiznfrm.supabase.co`

## 🔍 Verificar Base de Datos

### **En Supabase Dashboard:**
1. Ve a **Table Editor**
2. Verifica que las tablas se crearon correctamente
3. Revisa que los seeders insertaron datos

### **Comandos útiles en Render Shell:**
```bash
# Ver estado de migraciones
php artisan migrate:status

# Ejecutar seeders específicos
php artisan db:seed --class=UserSeeder

# Limpiar cache
php artisan cache:clear
php artisan config:clear
```

## 🐛 Solución de Problemas

### **Error de conexión a base de datos:**
- Verifica las credenciales en variables de entorno
- Asegúrate de que el password de Supabase sea correcto

### **Error de migraciones:**
```bash
php artisan migrate:fresh --seed
```

### **Error de permisos:**
```bash
chmod -R 755 storage
chmod -R 755 bootstrap/cache
```

## 📝 Notas Importantes

1. **Supabase**: Base de datos PostgreSQL gratuita
2. **Migraciones**: Se ejecutan automáticamente al desplegar
3. **Seeders**: Se ejecutan automáticamente después de migraciones
4. **Storage**: Los archivos se pierden al reiniciar (usa Supabase Storage si necesitas persistencia)

## 🎉 ¡Listo!

Una vez configurado, tu aplicación estará disponible en Render con la base de datos en Supabase.
