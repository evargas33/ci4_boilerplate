#!/bin/bash

#==============================================================================
# Script de Inicialización Rápida - CodeIgniter 4 + Boilerplate
# Versión simplificada con valores por defecto
#==============================================================================

set -e

# Colores
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}╔════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  Inicialización Rápida - CI4 + Boilerplate        ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════╝${NC}"
echo ""

# Valores por defecto
PROJECT_NAME=${1:-"MyNewProject"}
DB_NAME=${2:-"${PROJECT_NAME,,}_db"}
DB_USER=${3:-"root"}
DB_PASS=${4:-""}

echo -e "${GREEN}Proyecto:${NC} $PROJECT_NAME"
echo -e "${GREEN}Base de datos:${NC} $DB_NAME"
echo -e "${GREEN}Usuario DB:${NC} $DB_USER"
echo ""

read -p "¿Continuar? [S/n]: " CONFIRM
if [[ $CONFIRM =~ ^[Nn]$ ]]; then
    exit 0
fi

echo ""
echo "📦 Creando proyecto..."
composer create-project codeigniter4/appstarter "$PROJECT_NAME" --no-interaction

cd "$PROJECT_NAME"

echo "📦 Instalando boilerplate..."
composer require julio101290/boilerplate --no-interaction

echo "⚙️  Configurando .env..."
cp env .env

cat > .env << ENV_EOF
CI_ENVIRONMENT = development

app.baseURL = 'http://localhost:8080/'
app.indexPage = ''

database.default.hostname = localhost
database.default.database = $DB_NAME
database.default.username = $DB_USER
database.default.password = $DB_PASS
database.default.DBDriver = MySQLi
database.default.port = 3306
ENV_EOF

echo "🗄️  Creando base de datos..."
mysql -u"$DB_USER" -p"$DB_PASS" -e "CREATE DATABASE IF NOT EXISTS \`$DB_NAME\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>/dev/null || echo "⚠️  Crea la BD manualmente"

echo "🔐 Configurando autenticación..."
php spark auth:publish -n || true

echo "🚀 Instalando boilerplate..."
php spark boilerplate:install

echo "📝 Creando entidad User..."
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

echo "🎨 Configurando tema..."
mkdir -p app/Config
cat > app/Config/Boilerplate.php << BOILERPLATE_EOF
<?php

namespace Config;

use CodeIgniter\Config\BaseConfig;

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
            'user'   => ['visible' => true, 'shadow' => 0],
        ],
        'sidebar' => [
            'type'    => 'dark',
            'shadow'  => 4,
            'border'  => false,
            'compact' => true,
            'links'   => ['bg' => 'blue', 'shadow' => 1],
            'brand' => [
                'bg'   => 'gray-dark',
                'logo' => [
                    'icon'   => 'favicon.ico',
                    'text'   => '<strong>$PROJECT_NAME</strong>',
                    'shadow' => 2,
                ],
            ],
            'user' => ['visible' => true, 'shadow' => 2],
        ],
        'footer' => [
            'fixed'      => false,
            'vendorname' => '$PROJECT_NAME',
            'vendorlink' => '#',
        ],
    ];
}
BOILERPLATE_EOF

echo "🔒 Configurando permisos..."
chmod -R 755 writable/
mkdir -p public/uploads
chmod -R 777 public/uploads

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║              ✓ Instalación Completada             ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}📂 Directorio:${NC} $PROJECT_NAME"
echo -e "${BLUE}🗄️  Base de datos:${NC} $DB_NAME"
echo ""
echo -e "${BLUE}👤 Usuarios por defecto:${NC}"
echo "   admin / super-admin"
echo "   user  / super-user"
echo ""
echo -e "${BLUE}🚀 Para iniciar:${NC}"
echo "   cd $PROJECT_NAME"
echo "   php spark serve"
echo ""
echo -e "${BLUE}🌐 Accede a:${NC} http://localhost:8080/admin"
echo ""
