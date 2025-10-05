# 🚀 Guía de Despliegue - Floristeria Laravel

## 📋 Pasos para desplegar en Render

### 1. **Subir código a GitHub**
```bash
git add .
git commit -m "Preparar para despliegue en Render"
git push origin main
```

### 2. **Crear PostgreSQL Database en Render**
1. Ve a [Render Dashboard](https://dashboard.render.com)
2. Click "New +" → "PostgreSQL"
3. Configura:
   - **Name**: `floristeria-db`
   - **Database**: `floristeria`
   - **User**: `floristeria_user`
   - **Region**: `Oregon (US West)`
4. Click "Create Database"
5. **¡IMPORTANTE!** Copia las credenciales de conexión

### 3. **Crear Web Service en Render**
1. Click "New +" → "Web Service"
2. Conecta tu repositorio de GitHub
3. Configura:
   - **Name**: `floristeria-app`
   - **Runtime**: `Docker`
   - **Build Command**: (vacío)
   - **Start Command**: (vacío)

### 4. **Configurar Variables de Entorno**
En el Web Service, ve a "Environment" y agrega:

```env
APP_NAME=Floristeria
APP_ENV=production
APP_DEBUG=false
APP_URL=https://tu-app.onrender.com

DB_CONNECTION=pgsql
DB_HOST=tu-postgres-host
DB_PORT=5432
DB_DATABASE=tu-database-name
DB_USERNAME=tu-username
DB_PASSWORD=tu-password

# Otras variables necesarias
CACHE_DRIVER=file
SESSION_DRIVER=file
QUEUE_CONNECTION=sync
```

### 5. **Ejecutar Migraciones y Seeders**
Después del primer despliegue, ve a "Shell" en Render y ejecuta:

```bash
# Migrar base de datos
php artisan migrate --force

# Ejecutar seeders
php artisan db:seed --force

# Limpiar y cachear
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

### 6. **Crear Usuario Administrador**
```bash
php artisan tinker
```

En tinker:
```php
$user = new App\Models\User();
$user->name = 'Admin';
$user->email = 'admin@floristeria.com';
$user->password = bcrypt('password123');
$user->save();

$user->assignRole('admin');
exit
```

## 🔧 Comandos Útiles en Render

### Acceder a la consola:
```bash
# En Render Dashboard → Shell
php artisan migrate
php artisan db:seed
php artisan cache:clear
php artisan config:clear
```

### Ver logs:
```bash
# En Render Dashboard → Logs
```

## 📝 Notas Importantes

1. **Base de datos**: Render usa PostgreSQL, no MySQL
2. **Storage**: Los archivos subidos se pierden al reiniciar
3. **Cache**: Usa cache de archivos (no Redis)
4. **Sessions**: Usa sesiones de archivos
5. **Logs**: Revisa los logs en Render Dashboard

## 🐛 Solución de Problemas

### Error de permisos:
```bash
chmod -R 755 storage
chmod -R 755 bootstrap/cache
```

### Error de base de datos:
- Verifica las credenciales en variables de entorno
- Asegúrate de que la DB esté creada

### Error de migraciones:
```bash
php artisan migrate:fresh --seed
```

## 🎯 URLs del Proyecto

- **App**: `https://tu-app.onrender.com`
- **Admin**: `https://tu-app.onrender.com/admin/inicio`
- **Login**: `https://tu-app.onrender.com/login`

## 👤 Credenciales por Defecto

- **Email**: `admin@floristeria.com`
- **Password**: `password123`
