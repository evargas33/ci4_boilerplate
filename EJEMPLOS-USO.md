# Ejemplos de Uso - Inicializador de Proyectos

Esta guía contiene ejemplos prácticos de uso del sistema de inicialización.

## 📝 Índice

1. [Instalación Básica](#instalación-básica)
2. [Instalación con Configuración Personalizada](#instalación-con-configuración-personalizada)
3. [Instalación Rápida](#instalación-rápida)
4. [Casos de Uso Comunes](#casos-de-uso-comunes)
5. [Configuraciones Avanzadas](#configuraciones-avanzadas)

---

## Instalación Básica

### Ejemplo 1: Proyecto Simple

```bash
./init-project.sh
```

**Configuración durante la instalación:**

```
Nombre del proyecto [MyApp]: MiTienda
Directorio de instalación [./MiTienda]: [Enter]
Hostname de base de datos [localhost]: [Enter]
Puerto de base de datos [3306]: [Enter]
Nombre de base de datos: mitienda_db
Usuario de base de datos: root
Contraseña de base de datos: ****
Driver de base de datos [MySQLi]: [Enter]
URL base de la aplicación [http://localhost:8080]: [Enter]
Crear base de datos automáticamente? [s/N]: s
```

**Resultado:**
- Proyecto: `MiTienda/`
- BD: `mitienda_db`
- URL: `http://localhost:8080`

---

## Instalación con Configuración Personalizada

### Ejemplo 2: Proyecto con BD Remota

Crea archivo `config-remoto.conf`:

```bash
# config-remoto.conf
PROJECT_NAME="AppProduccion"
INSTALL_DIR="/var/www/html/app-prod"

DB_HOST="192.168.1.100"
DB_PORT="3306"
DB_NAME="produccion_db"
DB_USER="app_user"
DB_PASS="SecureP@ss123"
DB_DRIVER="MySQLi"
CREATE_DB="N"

BASE_URL="https://app.midominio.com"
CI_ENVIRONMENT="production"
```

Ejecuta:

```bash
./init-project.sh --config config-remoto.conf
```

---

### Ejemplo 3: Múltiples Proyectos con Diferentes Configuraciones

**Proyecto 1: Blog**

```bash
# blog-config.conf
PROJECT_NAME="MiBlog"
INSTALL_DIR="./blog"
DB_NAME="blog_db"
DB_USER="root"
DB_PASS=""
BASE_URL="http://localhost:8081"
APP_LANGUAGE="Spanish"
THEME_SIDEBAR_BG="purple"
VENDOR_NAME="Blog Team"
```

**Proyecto 2: E-commerce**

```bash
# shop-config.conf
PROJECT_NAME="TiendaOnline"
INSTALL_DIR="./tienda"
DB_NAME="shop_db"
DB_USER="root"
DB_PASS=""
BASE_URL="http://localhost:8082"
APP_LANGUAGE="Spanish"
THEME_SIDEBAR_BG="green"
VENDOR_NAME="Shop Team"
```

Ejecuta ambos:

```bash
./init-project.sh --config blog-config.conf
./init-project.sh --config shop-config.conf
```

---

## Instalación Rápida

### Ejemplo 4: Uso del Script Quick-Init

**Sintaxis:**
```bash
./quick-init.sh [nombre_proyecto] [nombre_bd] [usuario_bd] [contraseña_bd]
```

**Caso 1: Solo nombre de proyecto**

```bash
./quick-init.sh MiApp
```

Crea:
- Proyecto: `MiApp/`
- BD: `miapp_db`
- Usuario: `root`
- Pass: (vacío)

**Caso 2: Configuración completa**

```bash
./quick-init.sh TiendaXYZ tienda_xyz dbuser dbpass123
```

Crea:
- Proyecto: `TiendaXYZ/`
- BD: `tienda_xyz`
- Usuario: `dbuser`
- Pass: `dbpass123`

---

## Casos de Uso Comunes

### Ejemplo 5: Desarrollo Local con XAMPP/LAMPP

```bash
./init-project.sh
```

**Configuración:**

```
Nombre del proyecto: SistemaVentas
Directorio de instalación: /opt/lampp/htdocs/ventas
Hostname de base de datos: localhost
Puerto de base de datos: 3306
Nombre de base de datos: ventas_db
Usuario de base de datos: root
Contraseña de base de datos: [vacío]
URL base: http://localhost/ventas
Crear BD automáticamente?: s
```

**Iniciar:**

```bash
cd /opt/lampp/htdocs/ventas
php spark serve --host=0.0.0.0 --port=8080
```

Accede: `http://localhost:8080/admin`

---

### Ejemplo 6: Desarrollo con Docker

**1. Crear archivo de configuración:**

```bash
# docker-config.conf
PROJECT_NAME="AppDocker"
INSTALL_DIR="./app-docker"

DB_HOST="mysql-container"
DB_PORT="3306"
DB_NAME="docker_app"
DB_USER="docker_user"
DB_PASS="docker_pass"
CREATE_DB="N"

BASE_URL="http://localhost:9000"
```

**2. Crear docker-compose.yml:**

```yaml
version: '3.8'

services:
  mysql:
    image: mysql:8.0
    container_name: mysql-container
    environment:
      MYSQL_ROOT_PASSWORD: root_pass
      MYSQL_DATABASE: docker_app
      MYSQL_USER: docker_user
      MYSQL_PASSWORD: docker_pass
    ports:
      - "3306:3306"
    volumes:
      - mysql_data:/var/lib/mysql

  app:
    image: php:8.2-apache
    container_name: app-container
    volumes:
      - ./app-docker:/var/www/html
    ports:
      - "9000:80"
    depends_on:
      - mysql

volumes:
  mysql_data:
```

**3. Ejecutar:**

```bash
docker-compose up -d
./init-project.sh --config docker-config.conf
```

---

### Ejemplo 7: Ambiente de Staging

```bash
# staging-config.conf
PROJECT_NAME="AppStaging"
INSTALL_DIR="/home/staging/app"

DB_HOST="staging-db.ejemplo.com"
DB_PORT="3306"
DB_NAME="staging_db"
DB_USER="staging_user"
DB_PASS="Staging@Pass2024"
CREATE_DB="N"

BASE_URL="https://staging.ejemplo.com"
CI_ENVIRONMENT="development"

VENDOR_NAME="Staging Team"
VENDOR_LINK="https://ejemplo.com"
```

---

## Configuraciones Avanzadas

### Ejemplo 8: Proyecto Multi-Tenant

**Tenant 1:**

```bash
# tenant1-config.conf
PROJECT_NAME="ClienteA"
INSTALL_DIR="./clientes/clienteA"
DB_NAME="tenant_clienteA"
DB_USER="tenant_user"
DB_PASS="TenantPass123"
BASE_URL="https://clientea.miapp.com"
THEME_SIDEBAR_BG="blue"
```

**Tenant 2:**

```bash
# tenant2-config.conf
PROJECT_NAME="ClienteB"
INSTALL_DIR="./clientes/clienteB"
DB_NAME="tenant_clienteB"
DB_USER="tenant_user"
DB_PASS="TenantPass123"
BASE_URL="https://clienteb.miapp.com"
THEME_SIDEBAR_BG="red"
```

---

### Ejemplo 9: Configuración de Producción Completa

```bash
# production-config.conf
PROJECT_NAME="AppProduccion"
INSTALL_DIR="/var/www/produccion/app"

DB_HOST="prod-db-master.ejemplo.com"
DB_PORT="3306"
DB_NAME="prod_app_db"
DB_USER="prod_app_user"
DB_PASS="Pr0d_S3cur3_P@ssw0rd!"
DB_DRIVER="MySQLi"
CREATE_DB="N"

BASE_URL="https://app.miempresa.com"
CI_ENVIRONMENT="production"

THEME_NAVBAR_BG="white"
THEME_NAVBAR_TYPE="light"
THEME_SIDEBAR_TYPE="dark"
THEME_SIDEBAR_BG="indigo"

VENDOR_NAME="Mi Empresa S.A."
VENDOR_LINK="https://miempresa.com"

APP_LANGUAGE="Spanish"

AUTO_RUN_MIGRATIONS="Y"
CREATE_UPLOADS_DIR="Y"
SET_PERMISSIONS="Y"
```

**Pasos adicionales después de la instalación:**

```bash
cd /var/www/produccion/app

# Generar encryption key
php spark key:generate

# Configurar SSL
# Edita .env:
# app.forceGlobalSecureRequests = true

# Optimizar autoloader
composer dump-autoload --optimize

# Configurar permisos restrictivos
chmod -R 750 writable/
chown -R www-data:www-data .

# Configurar cron para tareas programadas
crontab -e
# */5 * * * * cd /var/www/produccion/app && php spark task:run
```

---

### Ejemplo 10: Desarrollo con Múltiples Bases de Datos

```bash
# multidb-config.conf
PROJECT_NAME="AppMultiDB"
INSTALL_DIR="./app-multidb"

# Base de datos principal
DB_HOST="localhost"
DB_NAME="app_main_db"
DB_USER="root"
DB_PASS=""

BASE_URL="http://localhost:8080"
```

**Después de la instalación, configura bases adicionales:**

Edita `app/Config/Database.php`:

```php
public $secondary = [
    'DSN'      => '',
    'hostname' => 'localhost',
    'username' => 'root',
    'password' => '',
    'database' => 'app_analytics_db',
    'DBDriver' => 'MySQLi',
    // ...
];

public $reports = [
    'DSN'      => '',
    'hostname' => 'localhost',
    'username' => 'root',
    'password' => '',
    'database' => 'app_reports_db',
    'DBDriver' => 'MySQLi',
    // ...
];
```

---

## Tips y Trucos

### Automatizar Múltiples Instalaciones

**Script batch:**

```bash
#!/bin/bash
# install-all.sh

projects=(
    "Proyecto1:proyecto1_db"
    "Proyecto2:proyecto2_db"
    "Proyecto3:proyecto3_db"
)

for project in "${projects[@]}"; do
    IFS=':' read -r name db <<< "$project"
    ./quick-init.sh "$name" "$db" "root" ""
done
```

### Verificar Instalación

```bash
cd MiProyecto
php spark about
php spark route:list
php spark migrate:status
```

### Backup Post-Instalación

```bash
# Backup del proyecto
tar -czf mi-proyecto-backup.tar.gz MiProyecto/

# Backup de la BD
mysqldump -u root -p mi_proyecto_db > mi_proyecto_db.sql
```

---

## Solución de Errores Comunes

### Error: Composer memory limit

```bash
COMPOSER_MEMORY_LIMIT=-1 ./init-project.sh
```

### Error: Permission denied en writable/

```bash
cd MiProyecto
sudo chmod -R 777 writable/
sudo chown -R $USER:$USER .
```

### Error: No se puede conectar a la BD

```bash
# Verifica el servicio
sudo service mysql status
sudo service mysql start

# Prueba conexión manual
mysql -u root -p -e "SHOW DATABASES;"
```

---

## Recursos Adicionales

- Ver `INIT-README.md` para documentación completa
- Ver `project-template.conf` para todas las opciones disponibles
- Consulta la documentación de CodeIgniter 4
- Revisa el README del boilerplate

---

**¿Más ejemplos?** Contribuye al proyecto con tus casos de uso.
