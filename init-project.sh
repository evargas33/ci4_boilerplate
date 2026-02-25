#!/bin/bash

#==============================================================================
# Script de Inicialización de Proyectos - CodeIgniter 4 + Boilerplate
# Versión: 1.0.0
# Autor: Sistema de Desarrollo
#==============================================================================

set -e

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuración por defecto
DEFAULT_PHP_VERSION="8.2"
DEFAULT_DB_HOST="localhost"
DEFAULT_DB_PORT="3306"
DEFAULT_DB_DRIVER="MySQLi"
DEFAULT_APP_NAME="MyApp"

#==============================================================================
# Funciones de utilidad
#==============================================================================

print_header() {
    echo -e "${BLUE}"
    echo "=============================================================================="
    echo "  CodeIgniter 4 + Boilerplate - Inicializador de Proyectos"
    echo "=============================================================================="
    echo -e "${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ Error: $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

#==============================================================================
# Validaciones del sistema
#==============================================================================

check_php_version() {
    print_info "Verificando versión de PHP..."

    if ! command -v php &> /dev/null; then
        print_error "PHP no está instalado"
        exit 1
    fi

    PHP_VERSION=$(php -r "echo PHP_VERSION;")
    REQUIRED_VERSION="8.2"

    if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$PHP_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then
        print_error "Se requiere PHP >= $REQUIRED_VERSION. Versión actual: $PHP_VERSION"
        exit 1
    fi

    print_success "PHP $PHP_VERSION instalado"
}

check_php_extensions() {
    print_info "Verificando extensiones de PHP..."

    REQUIRED_EXTENSIONS=("intl" "mbstring" "json" "curl")
    MISSING_EXTENSIONS=()

    for ext in "${REQUIRED_EXTENSIONS[@]}"; do
        if ! php -m | grep -q "^$ext$"; then
            MISSING_EXTENSIONS+=("$ext")
        fi
    done

    if [ ${#MISSING_EXTENSIONS[@]} -ne 0 ]; then
        print_error "Extensiones faltantes: ${MISSING_EXTENSIONS[*]}"
        echo "Instala con: sudo apt-get install php-${MISSING_EXTENSIONS[*]}"
        exit 1
    fi

    print_success "Todas las extensiones requeridas están instaladas"
}

check_composer() {
    print_info "Verificando Composer..."

    if ! command -v composer &> /dev/null; then
        print_error "Composer no está instalado"
        echo "Visita: https://getcomposer.org/download/"
        exit 1
    fi

    print_success "Composer instalado"
}

check_database_connection() {
    print_info "Verificando conexión a la base de datos..."

    if command -v mysql &> /dev/null; then
        if mysql -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASS" -e "SELECT 1" &> /dev/null; then
            print_success "Conexión a base de datos exitosa"
            return 0
        else
            print_warning "No se pudo conectar a la base de datos con las credenciales proporcionadas"
            return 1
        fi
    else
        print_warning "Cliente MySQL no encontrado, saltando verificación de conexión"
        return 1
    fi
}

#==============================================================================
# Funciones de configuración
#==============================================================================

get_project_info() {
    echo ""
    print_info "Configuración del proyecto"
    echo "==========================================="

    read -p "Nombre del proyecto [$DEFAULT_APP_NAME]: " PROJECT_NAME
    PROJECT_NAME=${PROJECT_NAME:-$DEFAULT_APP_NAME}

    read -p "Directorio de instalación [./$PROJECT_NAME]: " INSTALL_DIR
    INSTALL_DIR=${INSTALL_DIR:-./$PROJECT_NAME}

    read -p "Hostname de base de datos [$DEFAULT_DB_HOST]: " DB_HOST
    DB_HOST=${DB_HOST:-$DEFAULT_DB_HOST}

    read -p "Puerto de base de datos [$DEFAULT_DB_PORT]: " DB_PORT
    DB_PORT=${DB_PORT:-$DEFAULT_DB_PORT}

    read -p "Nombre de base de datos: " DB_NAME
    while [ -z "$DB_NAME" ]; do
        print_error "El nombre de la base de datos es requerido"
        read -p "Nombre de base de datos: " DB_NAME
    done

    read -p "Usuario de base de datos: " DB_USER
    while [ -z "$DB_USER" ]; do
        print_error "El usuario de base de datos es requerido"
        read -p "Usuario de base de datos: " DB_USER
    done

    read -sp "Contraseña de base de datos: " DB_PASS
    echo ""

    read -p "Driver de base de datos [$DEFAULT_DB_DRIVER]: " DB_DRIVER
    DB_DRIVER=${DB_DRIVER:-$DEFAULT_DB_DRIVER}

    read -p "URL base de la aplicación [http://localhost:8080]: " BASE_URL
    BASE_URL=${BASE_URL:-http://localhost:8080}

    read -p "Crear base de datos automáticamente? [s/N]: " CREATE_DB
    CREATE_DB=${CREATE_DB:-N}

    echo ""
    print_info "Resumen de configuración:"
    echo "  Proyecto: $PROJECT_NAME"
    echo "  Directorio: $INSTALL_DIR"
    echo "  Base de datos: $DB_NAME"
    echo "  Host: $DB_HOST:$DB_PORT"
    echo "  Usuario: $DB_USER"
    echo "  Driver: $DB_DRIVER"
    echo "  URL Base: $BASE_URL"
    echo ""

    read -p "¿Continuar con esta configuración? [S/n]: " CONFIRM
    CONFIRM=${CONFIRM:-S}

    if [[ ! $CONFIRM =~ ^[Ss]$ ]]; then
        print_error "Instalación cancelada por el usuario"
        exit 0
    fi
}

#==============================================================================
# Funciones de instalación
#==============================================================================

create_database() {
    if [[ $CREATE_DB =~ ^[Ss]$ ]]; then
        print_info "Creando base de datos..."

        if mysql -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASS" -e "CREATE DATABASE IF NOT EXISTS \`$DB_NAME\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>/dev/null; then
            print_success "Base de datos '$DB_NAME' creada/verificada"
        else
            print_warning "No se pudo crear la base de datos. Asegúrate de que exista manualmente."
        fi
    fi
}

create_project() {
    print_info "Creando proyecto CodeIgniter 4..."

    if [ -d "$INSTALL_DIR" ]; then
        print_error "El directorio $INSTALL_DIR ya existe"
        read -p "¿Desea eliminarlo y continuar? [s/N]: " DELETE_DIR
        if [[ $DELETE_DIR =~ ^[Ss]$ ]]; then
            rm -rf "$INSTALL_DIR"
            print_success "Directorio eliminado"
        else
            exit 1
        fi
    fi

    composer create-project codeigniter4/appstarter "$INSTALL_DIR" --no-interaction
    print_success "Proyecto CodeIgniter 4 creado"
}

install_boilerplate() {
    print_info "Instalando boilerplate..."

    cd "$INSTALL_DIR"
    composer require julio101290/boilerplate --no-interaction

    print_success "Boilerplate instalado"
}

configure_env() {
    print_info "Configurando archivo .env..."

    cd "$INSTALL_DIR"

    if [ ! -f .env ]; then
        cp env .env
    fi

    # Configurar variables de entorno
    sed -i "s|^# CI_ENVIRONMENT = production|CI_ENVIRONMENT = development|g" .env
    sed -i "s|CI_ENVIRONMENT = production|CI_ENVIRONMENT = development|g" .env

    sed -i "s|^# app.baseURL = ''|app.baseURL = '$BASE_URL'|g" .env
    sed -i "s|app.baseURL = ''|app.baseURL = '$BASE_URL'|g" .env

    sed -i "s|^# app.indexPage = ''|app.indexPage = ''|g" .env

    # Configurar base de datos
    sed -i "s|^# database.default.hostname = localhost|database.default.hostname = $DB_HOST|g" .env
    sed -i "s|database.default.hostname = localhost|database.default.hostname = $DB_HOST|g" .env

    sed -i "s|^# database.default.database = ci4|database.default.database = $DB_NAME|g" .env
    sed -i "s|database.default.database = ci4|database.default.database = $DB_NAME|g" .env

    sed -i "s|^# database.default.username = root|database.default.username = $DB_USER|g" .env
    sed -i "s|database.default.username = root|database.default.username = $DB_USER|g" .env

    sed -i "s|^# database.default.password = |database.default.password = $DB_PASS|g" .env
    sed -i "s|database.default.password = |database.default.password = $DB_PASS|g" .env

    sed -i "s|^# database.default.DBDriver = MySQLi|database.default.DBDriver = $DB_DRIVER|g" .env
    sed -i "s|database.default.DBDriver = MySQLi|database.default.DBDriver = $DB_DRIVER|g" .env

    sed -i "s|^# database.default.port = 3306|database.default.port = $DB_PORT|g" .env

    print_success "Archivo .env configurado"
}

configure_auth() {
    print_info "Configurando autenticación..."

    cd "$INSTALL_DIR"

    # Publicar Auth con respuestas automáticas
    expect << EOF
spawn php spark auth:publish
expect "Publish Migration? *" { send "y\r" }
expect "Publish Models? *" { send "n\r" }
expect "Publish Entities? *" { send "n\r" }
expect "Publish Controller? *" { send "n\r" }
expect "Publish Views? *" { send "n\r" }
expect "Publish Filters? *" { send "n\r" }
expect "Publish Config file? *" { send "y\r" }
expect "Publish Language file? *" { send "n\r" }
expect eof
EOF

    if [ ! -f "app/Config/Auth.php" ]; then
        print_error "No se pudo crear app/Config/Auth.php"
        return 1
    fi

    # Actualizar vistas en Auth.php
    cat > app/Config/Auth_views.tmp << 'VIEWS_EOF'
    public $views = [
        'login'           => 'julio101290\boilerplate\Views\Authentication\login',
        'register'        => 'julio101290\boilerplate\Views\Authentication\register',
        'forgot'          => 'julio101290\boilerplate\Views\Authentication\forgot',
        'reset'           => 'julio101290\boilerplate\Views\Authentication\reset',
        'emailForgot'     => 'julio101290\boilerplate\Views\Authentication\emails\forgot',
        'emailActivation' => 'julio101290\boilerplate\Views\Authentication\emails\activation',
    ];
VIEWS_EOF

    # Reemplazar la sección de vistas en Auth.php
    sed -i '/public \$views = \[/,/\];/{//!d;}' app/Config/Auth.php
    sed -i '/public \$views = \[/r app/Config/Auth_views.tmp' app/Config/Auth.php
    sed -i '/public \$views = \[/d' app/Config/Auth.php
    rm app/Config/Auth_views.tmp

    print_success "Autenticación configurada"
}

configure_filters() {
    print_info "Configurando filtros..."

    cd "$INSTALL_DIR"

    # Verificar si los filtros ya existen
    if grep -q "RoleFilter" app/Config/Filters.php; then
        print_warning "Los filtros ya están configurados"
        return 0
    fi

    # Backup del archivo
    cp app/Config/Filters.php app/Config/Filters.php.bak

    # Agregar imports si no existen
    if ! grep -q "use julio101290\\\\boilerplate\\\\Filters\\\\RoleFilter;" app/Config/Filters.php; then
        sed -i '/namespace Config;/a\
\
use Myth\\Auth\\Filters\\LoginFilter;\
use julio101290\\boilerplate\\Filters\\RoleFilter;\
use julio101290\\boilerplate\\Filters\\PermissionFilter;' app/Config/Filters.php
    fi

    # Agregar filtros al array aliases
    sed -i "/public \$aliases = \[/a\\
        'login'      => LoginFilter::class,\\
        'role'       => RoleFilter::class,\\
        'permission' => PermissionFilter::class," app/Config/Filters.php

    print_success "Filtros configurados"
}

configure_validation() {
    print_info "Configurando reglas de validación..."

    cd "$INSTALL_DIR"

    if grep -q "Myth\\\\Auth\\\\Authentication\\\\Passwords\\\\ValidationRules" app/Config/Validation.php; then
        print_warning "Reglas de validación ya configuradas"
        return 0
    fi

    # Agregar ValidationRules
    sed -i '/public \$ruleSets = \[/a\
        \Myth\\Auth\\Authentication\\Passwords\\ValidationRules::class,' app/Config/Validation.php

    print_success "Reglas de validación configuradas"
}

configure_user_entity() {
    print_info "Configurando entidad User..."

    cd "$INSTALL_DIR"

    if [ ! -f "app/Entities/User.php" ]; then
        mkdir -p app/Entities
        cat > app/Entities/User.php << 'USER_EOF'
<?php

namespace App\Entities;

use CodeIgniter\Entity\Entity;

class User extends Entity
{
    protected $casts = [
        'username'        => 'string',
        'email'           => 'string',
        'firstname'       => 'string',
        'lastname'        => 'string',
        'active'          => 'boolean',
        'force_pass_reset' => 'boolean',
    ];
}
USER_EOF
        print_success "Entidad User creada"
    else
        print_warning "La entidad User ya existe"
    fi
}

configure_boilerplate_config() {
    print_info "Configurando Boilerplate..."

    cd "$INSTALL_DIR"

    if [ ! -f "app/Config/Boilerplate.php" ]; then
        cat > app/Config/Boilerplate.php << BOILERPLATE_EOF
<?php

namespace Config;

use CodeIgniter\Config\BaseConfig;

/**
 * Class Boilerplate.
 */
class Boilerplate extends BaseConfig
{
    public \$appName = '$PROJECT_NAME';

    public \$dashboard = [
        'namespace'  => 'julio101290\boilerplate\Controllers',
        'controller' => 'DashboardController::index',
        'filter'     => 'permission:back-office',
    ];

    public \$i18n = 'Spanish';

    public \$theme = [
        'body-sm' => false,
        'navbar'  => [
            'bg'     => 'white',
            'type'   => 'light',
            'border' => true,
            'user'   => [
                'visible' => true,
                'shadow'  => 0,
            ],
        ],
        'sidebar' => [
            'type'    => 'dark',
            'shadow'  => 4,
            'border'  => false,
            'compact' => true,
            'links'   => [
                'bg'     => 'blue',
                'shadow' => 1,
            ],
            'brand' => [
                'bg'   => 'gray-dark',
                'logo' => [
                    'icon'   => 'favicon.ico',
                    'text'   => '<strong>$PROJECT_NAME</strong>',
                    'shadow' => 2,
                ],
            ],
            'user' => [
                'visible' => true,
                'shadow'  => 2,
            ],
        ],
        'footer' => [
            'fixed'      => false,
            'vendorname' => '$PROJECT_NAME Team',
            'vendorlink' => '#',
        ],
    ];
}
BOILERPLATE_EOF
        print_success "Configuración de Boilerplate creada"
    else
        print_warning "La configuración de Boilerplate ya existe"
    fi
}

run_migrations() {
    print_info "Ejecutando instalación de boilerplate..."

    cd "$INSTALL_DIR"

    php spark boilerplate:install

    print_success "Migraciones ejecutadas"
}

set_permissions() {
    print_info "Configurando permisos de directorios..."

    cd "$INSTALL_DIR"

    chmod -R 755 writable/
    chmod -R 755 public/

    if [ -d "public/uploads" ]; then
        chmod -R 777 public/uploads
    else
        mkdir -p public/uploads
        chmod -R 777 public/uploads
    fi

    print_success "Permisos configurados"
}

#==============================================================================
# Función principal
#==============================================================================

main() {
    print_header

    # Validaciones
    check_php_version
    check_php_extensions
    check_composer

    # Obtener información del proyecto
    get_project_info

    # Verificar conexión a BD
    check_database_connection

    # Crear base de datos si es necesario
    create_database

    # Instalación
    echo ""
    print_info "Iniciando instalación..."
    echo ""

    create_project
    install_boilerplate
    configure_env

    # Verificar si expect está instalado para configuración interactiva
    if command -v expect &> /dev/null; then
        configure_auth
    else
        print_warning "El paquete 'expect' no está instalado. Se omitirá la configuración automática de auth."
        print_info "Ejecuta manualmente: php spark auth:publish"
    fi

    configure_filters
    configure_validation
    configure_user_entity
    configure_boilerplate_config
    run_migrations
    set_permissions

    # Resumen final
    echo ""
    echo -e "${GREEN}=============================================================================="
    echo "  ✓ Instalación completada exitosamente"
    echo "==============================================================================${NC}"
    echo ""
    print_info "Información del proyecto:"
    echo "  Directorio: $INSTALL_DIR"
    echo "  Base de datos: $DB_NAME"
    echo "  URL: $BASE_URL"
    echo ""
    print_info "Usuarios por defecto:"
    echo "  Admin  - usuario: admin / contraseña: super-admin"
    echo "  User   - usuario: user  / contraseña: super-user"
    echo ""
    print_info "Para iniciar el servidor de desarrollo:"
    echo "  cd $INSTALL_DIR"
    echo "  php spark serve"
    echo ""
    print_info "Accede a: $BASE_URL/admin"
    echo ""
}

# Ejecutar script
main
