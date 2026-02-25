#!/bin/bash

#==============================================================================
# Script de Verificación - Validar instalación del inicializador
#==============================================================================

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}╔════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║      Verificación del Sistema Inicializador       ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════╝${NC}"
echo ""

ERRORS=0
WARNINGS=0

# Función para checks
check_pass() {
    echo -e "  ${GREEN}✓${NC} $1"
}

check_fail() {
    echo -e "  ${RED}✗${NC} $1"
    ((ERRORS++))
}

check_warn() {
    echo -e "  ${YELLOW}⚠${NC} $1"
    ((WARNINGS++))
}

# 1. Verificar archivos del sistema
echo -e "${BLUE}[1] Verificando archivos del sistema...${NC}"

if [ -f "init-project.sh" ]; then
    check_pass "init-project.sh encontrado"
else
    check_fail "init-project.sh NO encontrado"
fi

if [ -f "quick-init.sh" ]; then
    check_pass "quick-init.sh encontrado"
else
    check_fail "quick-init.sh NO encontrado"
fi

if [ -f "project-template.conf" ]; then
    check_pass "project-template.conf encontrado"
else
    check_warn "project-template.conf NO encontrado"
fi

if [ -f "INIT-README.md" ]; then
    check_pass "INIT-README.md encontrado"
else
    check_warn "INIT-README.md NO encontrado"
fi

if [ -f "EJEMPLOS-USO.md" ]; then
    check_pass "EJEMPLOS-USO.md encontrado"
else
    check_warn "EJEMPLOS-USO.md NO encontrado"
fi

echo ""

# 2. Verificar permisos de ejecución
echo -e "${BLUE}[2] Verificando permisos de ejecución...${NC}"

if [ -x "init-project.sh" ]; then
    check_pass "init-project.sh es ejecutable"
else
    check_fail "init-project.sh NO es ejecutable"
fi

if [ -x "quick-init.sh" ]; then
    check_pass "quick-init.sh es ejecutable"
else
    check_fail "quick-init.sh NO es ejecutable"
fi

echo ""

# 3. Verificar dependencias del sistema
echo -e "${BLUE}[3] Verificando dependencias del sistema...${NC}"

if command -v php &> /dev/null; then
    PHP_VERSION=$(php -r "echo PHP_VERSION;")
    check_pass "PHP instalado (versión $PHP_VERSION)"

    if [ "$(printf '%s\n' "8.2" "$PHP_VERSION" | sort -V | head -n1)" = "8.2" ]; then
        check_pass "Versión de PHP >= 8.2"
    else
        check_fail "Versión de PHP < 8.2 (actual: $PHP_VERSION)"
    fi
else
    check_fail "PHP NO instalado"
fi

if command -v composer &> /dev/null; then
    COMPOSER_VERSION=$(composer --version 2>&1 | grep -oP 'version \K[0-9.]+')
    check_pass "Composer instalado (versión $COMPOSER_VERSION)"
else
    check_fail "Composer NO instalado"
fi

if command -v mysql &> /dev/null; then
    check_pass "MySQL cliente instalado"
else
    check_warn "MySQL cliente NO instalado (opcional)"
fi

if command -v git &> /dev/null; then
    check_pass "Git instalado"
else
    check_warn "Git NO instalado (opcional)"
fi

if command -v expect &> /dev/null; then
    check_pass "Expect instalado"
else
    check_warn "Expect NO instalado (recomendado para auto-configuración)"
fi

echo ""

# 4. Verificar extensiones de PHP
echo -e "${BLUE}[4] Verificando extensiones de PHP...${NC}"

REQUIRED_EXTENSIONS=("intl" "mbstring" "json" "curl")

for ext in "${REQUIRED_EXTENSIONS[@]}"; do
    if php -m | grep -q "^$ext$"; then
        check_pass "Extensión $ext instalada"
    else
        check_fail "Extensión $ext NO instalada"
    fi
done

echo ""

# 5. Verificar servicios
echo -e "${BLUE}[5] Verificando servicios...${NC}"

if systemctl is-active --quiet mysql 2>/dev/null || service mysql status &> /dev/null; then
    check_pass "Servicio MySQL activo"
elif systemctl is-active --quiet mariadb 2>/dev/null || service mariadb status &> /dev/null; then
    check_pass "Servicio MariaDB activo"
else
    check_warn "Servicio MySQL/MariaDB NO detectado o inactivo"
fi

if systemctl is-active --quiet apache2 2>/dev/null || service apache2 status &> /dev/null; then
    check_pass "Servicio Apache activo"
elif systemctl is-active --quiet nginx 2>/dev/null || service nginx status &> /dev/null; then
    check_pass "Servicio Nginx activo"
else
    check_warn "Servicio web NO detectado (Apache/Nginx)"
fi

echo ""

# Resumen final
echo -e "${BLUE}╔════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║              Resumen de Verificación              ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════╝${NC}"
echo ""

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}✓ Sistema completamente listo${NC}"
    echo ""
    echo "Puedes ejecutar:"
    echo "  ./init-project.sh    - Instalación interactiva"
    echo "  ./quick-init.sh      - Instalación rápida"
    echo ""
    exit 0
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}⚠ Sistema listo con advertencias${NC}"
    echo -e "  ${YELLOW}Advertencias: $WARNINGS${NC}"
    echo ""
    echo "El sistema funcionará, pero considera instalar los componentes faltantes."
    echo ""
    exit 0
else
    echo -e "${RED}✗ Sistema NO listo${NC}"
    echo -e "  ${RED}Errores: $ERRORS${NC}"
    echo -e "  ${YELLOW}Advertencias: $WARNINGS${NC}"
    echo ""
    echo "Corrige los errores antes de continuar."
    echo ""
    exit 1
fi
