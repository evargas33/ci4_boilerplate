# 🚀 Sistema de Inicialización de Proyectos

Sistema automatizado para crear proyectos CodeIgniter 4 con Boilerplate preconfigurado.

## 📦 Contenido del Paquete

```
inicializador-ci4/
├── init-project.sh          # Script principal (completo e interactivo)
├── quick-init.sh            # Script de inicio rápido
├── verify-installation.sh   # Verificador del sistema
├── project-template.conf    # Plantilla de configuración
├── INIT-README.md          # Documentación completa
├── EJEMPLOS-USO.md         # Ejemplos prácticos
└── INSTALACION.md          # Esta guía (inicio rápido)
```

## ⚡ Inicio Rápido (5 minutos)

### 1. Verificar Sistema

```bash
chmod +x verify-installation.sh
./verify-installation.sh
```

Si hay errores, instala las dependencias faltantes.

### 2. Crear Tu Primer Proyecto

**Opción A: Rápida (valores por defecto)**

```bash
./quick-init.sh MiProyecto
```

**Opción B: Interactiva (configuración personalizada)**

```bash
./init-project.sh
```

Responde las preguntas:
- Nombre del proyecto
- Base de datos
- Credenciales
- URL base

### 3. Iniciar Proyecto

```bash
cd MiProyecto
php spark serve
```

Abre: http://localhost:8080/admin

**Usuario:** admin
**Contraseña:** super-admin

---

## 📋 Requisitos Mínimos

| Requisito | Versión Mínima |
|-----------|---------------|
| PHP       | 8.2+         |
| Composer  | 2.x          |
| MySQL/MariaDB | 5.7+ / 10.x |

### Extensiones PHP Requeridas

- intl
- mbstring
- json
- curl
- mysqlnd

### Instalación de Dependencias

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install php8.2 php8.2-cli php8.2-intl php8.2-mbstring \
                     php8.2-curl php8.2-mysql composer mysql-server
```

**CentOS/RHEL:**
```bash
sudo yum install php82 php82-cli php82-intl php82-mbstring \
                 php82-curl php82-mysqlnd composer mariadb-server
```

---

## 🎯 Casos de Uso Comunes

### Proyecto Local de Desarrollo

```bash
./quick-init.sh MiApp miapp_db root ""
cd MiApp
php spark serve
```

### Proyecto con Configuración Personalizada

1. Copia la plantilla:
```bash
cp project-template.conf mi-config.conf
```

2. Edita `mi-config.conf`:
```bash
PROJECT_NAME="MiProyecto"
DB_NAME="miproyecto_db"
DB_USER="root"
DB_PASS="mipassword"
BASE_URL="http://localhost:8080"
```

3. Ejecuta:
```bash
./init-project.sh --config mi-config.conf
```

### Múltiples Proyectos

```bash
./quick-init.sh Proyecto1 proyecto1_db
./quick-init.sh Proyecto2 proyecto2_db
./quick-init.sh Proyecto3 proyecto3_db
```

---

## 🔧 Opciones de Configuración

### init-project.sh

**Modo Interactivo:**
```bash
./init-project.sh
```

**Con archivo de configuración:**
```bash
./init-project.sh --config mi-config.conf
```

### quick-init.sh

**Sintaxis:**
```bash
./quick-init.sh [nombre] [bd] [usuario] [password]
```

**Ejemplos:**
```bash
./quick-init.sh MiApp
./quick-init.sh MiApp custom_db
./quick-init.sh MiApp custom_db dbuser
./quick-init.sh MiApp custom_db dbuser dbpass
```

---

## ✅ Verificación Post-Instalación

### Verificar Instalación

```bash
cd MiProyecto
php spark about
```

### Verificar Rutas

```bash
php spark route:list
```

### Verificar Migraciones

```bash
php spark migrate:status
```

### Verificar Base de Datos

```bash
mysql -u root -p -e "USE miproyecto_db; SHOW TABLES;"
```

---

## 🎨 Personalización Post-Instalación

### Cambiar Nombre de la Aplicación

Edita `app/Config/Boilerplate.php`:

```php
public $appName = 'Mi Nueva App';
```

### Personalizar Tema

```php
public $theme = [
    'navbar' => [
        'bg' => 'blue',        // Color del navbar
        'type' => 'dark',      // dark o light
    ],
    'sidebar' => [
        'type' => 'dark',
        'links' => [
            'bg' => 'purple',  // azul, rojo, verde, púrpura, etc.
        ],
    ],
];
```

### Configurar URL Base

Edita `.env`:

```bash
app.baseURL = 'http://localhost:8080/'
```

---

## 🐛 Solución de Problemas Rápida

### Error: Permission denied

```bash
chmod +x init-project.sh quick-init.sh verify-installation.sh
```

### Error: PHP version too old

```bash
php -v  # Verifica versión
sudo apt-get install php8.2  # Actualiza si necesario
```

### Error: Composer not found

```bash
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer
```

### Error: Can't connect to MySQL

```bash
sudo service mysql start
mysql -u root -p  # Verifica credenciales
```

### Error: Extension not found

```bash
# Instala extensiones faltantes
sudo apt-get install php8.2-intl php8.2-mbstring php8.2-curl
sudo service apache2 restart  # o nginx
```

---

## 📚 Documentación Completa

- **INIT-README.md** - Documentación detallada del sistema
- **EJEMPLOS-USO.md** - 10+ ejemplos de casos de uso
- **project-template.conf** - Todas las opciones de configuración

---

## 🔐 Seguridad

### Usuarios por Defecto

⚠️ **IMPORTANTE:** Cambia estas credenciales después de instalar:

| Usuario | Contraseña   | Rol   |
|---------|--------------|-------|
| admin   | super-admin  | Admin |
| user    | super-user   | User  |

### Cambiar Contraseñas

1. Accede a: `http://localhost:8080/admin`
2. Login como admin
3. Ve a: Usuarios > Editar
4. Cambia las contraseñas

### Antes de Producción

```bash
# 1. Cambiar a producción en .env
CI_ENVIRONMENT = production

# 2. Generar encryption key
php spark key:generate

# 3. Configurar HTTPS
app.forceGlobalSecureRequests = true

# 4. Permisos restrictivos
chmod -R 750 writable/
```

---

## 🤝 Ayuda y Soporte

### Recursos

- CodeIgniter 4: https://codeigniter.com/user_guide/
- Boilerplate: https://github.com/julio101290/boilerplate
- AdminLTE: https://adminlte.io/docs/3.0/

### Verificar Sistema

```bash
./verify-installation.sh
```

### Comandos Útiles

```bash
# Ver versión de PHP
php -v

# Ver extensiones
php -m

# Ver versión de Composer
composer --version

# Ver estado de MySQL
sudo service mysql status

# Ver logs de CodeIgniter
tail -f writable/logs/log-*.log
```

---

## 🚦 Próximos Pasos

1. ✅ Verificar instalación: `./verify-installation.sh`
2. ✅ Crear proyecto: `./init-project.sh` o `./quick-init.sh`
3. ✅ Iniciar servidor: `php spark serve`
4. ✅ Acceder a admin: `http://localhost:8080/admin`
5. ✅ Cambiar contraseñas
6. ✅ Personalizar configuración
7. ✅ Comenzar a desarrollar

---

## 📝 Checklist de Inicio

```
□ Verificar requisitos del sistema
□ Ejecutar verify-installation.sh
□ Crear base de datos (manual o automático)
□ Ejecutar init-project.sh o quick-init.sh
□ Verificar instalación (php spark about)
□ Iniciar servidor (php spark serve)
□ Acceder a /admin
□ Cambiar contraseñas por defecto
□ Personalizar app/Config/Boilerplate.php
□ Comenzar desarrollo
```

---

**¿Listo para comenzar?**

```bash
./verify-installation.sh && ./quick-init.sh MiPrimerProyecto
```

¡Feliz desarrollo! 🎉
