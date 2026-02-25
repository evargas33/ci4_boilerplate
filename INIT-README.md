# Inicializador de Proyectos - CodeIgniter 4 + Boilerplate

Sistema automatizado para crear proyectos CodeIgniter 4 con Boilerplate preconfigurado.

## 🚀 Características

- ✅ Instalación completamente automatizada
- ✅ Configuración de base de datos interactiva
- ✅ Sistema de autenticación preconfigurado
- ✅ Roles y permisos listos para usar
- ✅ Tema AdminLTE 3 configurado
- ✅ Usuarios por defecto creados
- ✅ Validaciones del sistema

## 📋 Requisitos

### Software Requerido

- **PHP** >= 8.2
- **Composer** (última versión)
- **MySQL/MariaDB** (u otro motor compatible)
- **Git** (opcional)

### Extensiones de PHP Requeridas

- intl
- mbstring
- json
- curl
- mysqlnd (para MySQL)

### Paquetes Opcionales

- `expect` - Para configuración totalmente automática

```bash
# Ubuntu/Debian
sudo apt-get install expect

# CentOS/RHEL
sudo yum install expect
```

## 🔧 Instalación

### 1. Clonar o Descargar el Script

```bash
# Opción 1: Desde un repositorio
git clone https://github.com/tu-usuario/ci4-boilerplate-init.git
cd ci4-boilerplate-init

# Opción 2: Descargar directamente
wget https://ejemplo.com/init-project.sh
chmod +x init-project.sh
```

### 2. Dar Permisos de Ejecución

```bash
chmod +x init-project.sh
```

## 📖 Uso

### Modo Interactivo (Recomendado)

```bash
./init-project.sh
```

El script te guiará a través de un proceso interactivo solicitando:

1. **Nombre del proyecto**
2. **Directorio de instalación**
3. **Configuración de base de datos**
   - Hostname
   - Puerto
   - Nombre de la BD
   - Usuario y contraseña
4. **URL base de la aplicación**
5. **Crear BD automáticamente** (opcional)

### Modo con Archivo de Configuración

Crea un archivo de configuración personalizado:

```bash
cp project-template.conf mi-proyecto.conf
nano mi-proyecto.conf  # Edita los valores
```

Ejecuta el script con tu configuración:

```bash
./init-project.sh --config mi-proyecto.conf
```

### Ejemplo de Configuración Rápida

```bash
# Crear proyecto con configuración mínima
./init-project.sh
```

**Respuestas sugeridas:**
```
Nombre del proyecto: MiProyecto
Directorio de instalación: ./MiProyecto
Hostname de base de datos: localhost
Puerto de base de datos: 3306
Nombre de base de datos: miproyecto_db
Usuario de base de datos: root
Contraseña de base de datos: [tu contraseña]
Driver de base de datos: MySQLi
URL base de la aplicación: http://localhost:8080
Crear base de datos automáticamente?: s
```

## 🎯 Proceso de Instalación

El script ejecuta automáticamente los siguientes pasos:

### 1. Validaciones del Sistema
- ✓ Verifica versión de PHP (>= 8.2)
- ✓ Verifica extensiones requeridas
- ✓ Verifica instalación de Composer
- ✓ Prueba conexión a base de datos

### 2. Creación del Proyecto
- ✓ Crea proyecto CodeIgniter 4
- ✓ Instala paquete julio101290/boilerplate
- ✓ Configura dependencias

### 3. Configuración del Sistema
- ✓ Genera y configura archivo `.env`
- ✓ Configura autenticación (Myth/Auth)
- ✓ Configura filtros de seguridad
- ✓ Configura validaciones
- ✓ Crea entidad User
- ✓ Configura tema Boilerplate

### 4. Base de Datos
- ✓ Crea base de datos (opcional)
- ✓ Ejecuta migraciones
- ✓ Ejecuta seeders
- ✓ Crea usuarios por defecto

### 5. Configuración Final
- ✓ Establece permisos de directorios
- ✓ Crea directorio de uploads
- ✓ Verifica instalación

## 👤 Usuarios por Defecto

Después de la instalación, tendrás dos usuarios creados:

| Usuario | Contraseña   | Rol   | Descripción          |
|---------|--------------|-------|----------------------|
| admin   | super-admin  | Admin | Acceso completo      |
| user    | super-user   | User  | Acceso básico        |

**⚠️ IMPORTANTE:** Cambia estas contraseñas en producción.

## 🖥️ Iniciar el Servidor

```bash
cd MiProyecto
php spark serve
```

Accede a: `http://localhost:8080/admin`

## 📁 Estructura del Proyecto Creado

```
MiProyecto/
├── app/
│   ├── Config/
│   │   ├── Auth.php          # Configuración de autenticación
│   │   ├── Boilerplate.php   # Configuración de tema
│   │   ├── Database.php      # Configuración de BD
│   │   └── Filters.php       # Filtros de seguridad
│   ├── Controllers/
│   ├── Entities/
│   │   └── User.php          # Entidad de usuario
│   ├── Models/
│   └── Views/
├── public/
│   ├── uploads/              # Directorio de uploads
│   └── index.php
├── vendor/
├── writable/
├── .env                      # Variables de entorno
├── composer.json
└── spark
```

## 🔧 Configuración Post-Instalación

### Personalizar el Tema

Edita `app/Config/Boilerplate.php`:

```php
public $appName = 'Mi Aplicación';

public $theme = [
    'navbar' => [
        'bg' => 'white',      // Color del navbar
        'type' => 'light',    // dark o light
    ],
    'sidebar' => [
        'type' => 'dark',     // dark o light
        'links' => [
            'bg' => 'blue',   // Color de enlaces
        ],
    ],
];
```

### Configurar Base URL

Edita `.env`:

```bash
app.baseURL = 'http://tu-dominio.com/'
```

### Configurar Correo Electrónico

Edita `app/Config/Email.php` para notificaciones:

```php
public $fromEmail = 'noreply@tu-dominio.com';
public $fromName = 'Mi Aplicación';
```

## 🐛 Solución de Problemas

### Error: "PHP version too old"

```bash
# Verifica tu versión
php -v

# Actualiza PHP (Ubuntu/Debian)
sudo apt-get update
sudo apt-get install php8.2
```

### Error: "Composer not found"

```bash
# Instala Composer
wget https://getcomposer.org/installer
php installer --install-dir=/usr/local/bin --filename=composer
```

### Error: "Extension not found"

```bash
# Ubuntu/Debian
sudo apt-get install php8.2-intl php8.2-mbstring php8.2-curl

# Reinicia el servicio web
sudo service apache2 restart
# o
sudo service nginx restart
```

### Error de Conexión a Base de Datos

1. Verifica que MySQL esté corriendo:
```bash
sudo service mysql status
```

2. Verifica credenciales:
```bash
mysql -u root -p
```

3. Verifica el archivo `.env`:
```bash
nano .env
# Revisa las líneas database.*
```

### Error: "Permission denied"

```bash
# Da permisos correctos
chmod -R 755 writable/
chmod -R 755 public/
chmod -R 777 public/uploads/
```

## 📚 Recursos Adicionales

- [Documentación CodeIgniter 4](https://codeigniter.com/user_guide/)
- [Boilerplate GitHub](https://github.com/julio101290/boilerplate)
- [AdminLTE Docs](https://adminlte.io/docs/3.0/)
- [Myth/Auth](https://github.com/lonnieezell/myth-auth)

## 🔐 Seguridad

### Antes de Producción

1. **Cambia las contraseñas por defecto**
2. **Configura CI_ENVIRONMENT = production en .env**
3. **Genera encryption.key**:
   ```bash
   php spark key:generate
   ```
4. **Configura HTTPS**
5. **Revisa permisos de archivos**
6. **Deshabilita el debug mode**

### Recomendaciones

- No subas el archivo `.env` al repositorio
- Usa variables de entorno en producción
- Implementa rate limiting
- Mantén las dependencias actualizadas

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea tu feature branch
3. Commit tus cambios
4. Push a la branch
5. Abre un Pull Request

## 📝 Changelog

### v1.0.0 (2024)
- Versión inicial
- Instalación automatizada completa
- Configuración interactiva
- Soporte para archivo de configuración
- Validaciones del sistema

## 📄 Licencia

Este proyecto está bajo la Licencia MIT.

## 👨‍💻 Autor

Sistema de Desarrollo
- Email: desarrollo@ejemplo.com
- GitHub: @tu-usuario

## 🙏 Agradecimientos

- [CodeIgniter 4 Team](https://codeigniter.com/)
- [julio101290](https://github.com/julio101290) - Por el Boilerplate
- [agungsugiarto](https://github.com/agungsugiarto) - Boilerplate original
- Comunidad de CodeIgniter

---

**¿Necesitas ayuda?** Abre un issue en GitHub o contacta al equipo de desarrollo.
