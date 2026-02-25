# 🎉 Sistema de Inicialización - CodeIgniter 4 + Boilerplate

Sistema completo para automatizar la creación de proyectos con CodeIgniter 4 y julio101290/boilerplate.

## 📦 Archivos del Sistema

| Archivo | Tamaño | Descripción |
|---------|--------|-------------|
| `init-project.sh` | 17KB | Script principal con instalación completa e interactiva |
| `quick-init.sh` | 5.0KB | Script de instalación rápida con valores por defecto |
| `verify-installation.sh` | 5.7KB | Verificador de requisitos del sistema |
| `project-template.conf` | 1.3KB | Plantilla de configuración personalizable |
| `INSTALACION.md` | - | Guía de inicio rápido |
| `INIT-README.md` | 7.9KB | Documentación completa del sistema |
| `EJEMPLOS-USO.md` | 8.6KB | 10+ ejemplos de casos de uso |

## 🚀 Inicio Rápido

### 1️⃣ Verificar el Sistema

```bash
./verify-installation.sh
```

### 2️⃣ Crear un Proyecto

**Opción A - Instalación Rápida:**
```bash
./quick-init.sh MiProyecto
```

**Opción B - Instalación Interactiva:**
```bash
./init-project.sh
```

### 3️⃣ Iniciar y Usar

```bash
cd MiProyecto
php spark serve
```

Accede a: **http://localhost:8080/admin**

**Credenciales:**
- Usuario: `admin` / Contraseña: `super-admin`
- Usuario: `user` / Contraseña: `super-user`

## 📋 Características

- ✅ **Instalación 100% automatizada**
- ✅ **Configuración interactiva o por archivo**
- ✅ **Validación de requisitos del sistema**
- ✅ **Creación automática de base de datos**
- ✅ **Sistema de autenticación preconfigurado**
- ✅ **Roles y permisos listos**
- ✅ **Tema AdminLTE 3 personalizable**
- ✅ **Usuarios de prueba creados**
- ✅ **Múltiples ejemplos de uso**

## 🎯 Casos de Uso

### Desarrollo Local Simple

```bash
./quick-init.sh MiApp
cd MiApp
php spark serve
```

### Con Configuración Personalizada

```bash
# 1. Copiar plantilla
cp project-template.conf mi-config.conf

# 2. Editar configuración
nano mi-config.conf

# 3. Ejecutar instalación
./init-project.sh --config mi-config.conf
```

### Múltiples Proyectos

```bash
./quick-init.sh Proyecto1 proyecto1_db
./quick-init.sh Proyecto2 proyecto2_db
./quick-init.sh Proyecto3 proyecto3_db
```

## 📚 Documentación

- **INSTALACION.md** - Lee esto primero (guía rápida)
- **INIT-README.md** - Documentación completa
- **EJEMPLOS-USO.md** - Ejemplos paso a paso

## 🛠️ Requisitos

- PHP >= 8.2
- Composer
- MySQL/MariaDB
- Extensiones: intl, mbstring, json, curl

### Verificar Requisitos

```bash
./verify-installation.sh
```

## 🎨 Componentes Instalados

| Componente | Versión | Descripción |
|------------|---------|-------------|
| CodeIgniter 4 | 4.7+ | Framework PHP |
| julio101290/boilerplate | 1.5+ | Sistema administrativo |
| julio101290/auth | 1.0+ | Autenticación y permisos |
| AdminLTE | 3.x | Tema admin |
| Bootstrap | 4.x | Framework CSS |
| Font Awesome | 5.x | Iconos |

## 🔧 Personalización

### Cambiar Nombre de la App

Edita `app/Config/Boilerplate.php`:

```php
public $appName = 'Mi Nueva Aplicación';
```

### Personalizar Colores del Tema

```php
public $theme = [
    'sidebar' => [
        'links' => [
            'bg' => 'purple',  // blue, red, green, purple, etc.
        ],
    ],
];
```

## 📖 Guía de Scripts

### init-project.sh

**Script principal completo con todas las características:**

- Validación exhaustiva del sistema
- Configuración interactiva paso a paso
- Creación automática de base de datos
- Configuración completa de archivos
- Ejecución de migraciones y seeders
- Configuración de permisos

**Uso:**
```bash
./init-project.sh                     # Modo interactivo
./init-project.sh --config file.conf  # Con archivo de configuración
```

### quick-init.sh

**Script rápido para desarrollo:**

- Instalación con valores por defecto
- Ideal para pruebas rápidas
- Menos validaciones
- Más rápido

**Sintaxis:**
```bash
./quick-init.sh [nombre] [bd] [usuario] [password]
```

**Ejemplos:**
```bash
./quick-init.sh MiApp
./quick-init.sh MiApp custom_db
./quick-init.sh MiApp custom_db root secret
```

### verify-installation.sh

**Verificador de requisitos:**

- Verifica versión de PHP
- Verifica extensiones requeridas
- Verifica Composer
- Verifica servicios (MySQL, Apache/Nginx)
- Verifica archivos del sistema

**Uso:**
```bash
./verify-installation.sh
```

## 🗂️ Estructura de Proyecto Generado

```
MiProyecto/
├── app/
│   ├── Config/
│   │   ├── Auth.php           ✓ Configurado
│   │   ├── Boilerplate.php    ✓ Configurado
│   │   ├── Database.php       ✓ Configurado
│   │   ├── Filters.php        ✓ Configurado
│   │   └── Validation.php     ✓ Configurado
│   ├── Controllers/
│   ├── Database/
│   │   └── Migrations/        ✓ Ejecutadas
│   ├── Entities/
│   │   └── User.php           ✓ Creado
│   ├── Models/
│   └── Views/
├── public/
│   ├── uploads/               ✓ Creado con permisos
│   └── index.php
├── vendor/
│   └── julio101290/
│       ├── boilerplate/       ✓ Instalado
│       └── auth/              ✓ Instalado
├── writable/                  ✓ Permisos configurados
├── .env                       ✓ Configurado
├── composer.json
└── spark
```

## 🔐 Seguridad

### Usuarios por Defecto

⚠️ **Cambia estas contraseñas inmediatamente:**

```
admin / super-admin  → Acceso completo
user  / super-user   → Acceso básico
```

### Lista de Seguridad

```
□ Cambiar contraseñas por defecto
□ Generar encryption key: php spark key:generate
□ Configurar .env en producción
□ Habilitar HTTPS en producción
□ Configurar permisos restrictivos
□ Revisar configuración de CORS
□ Habilitar CSP si es necesario
```

## 🐛 Solución de Problemas

### Error: Permission denied en scripts

```bash
chmod +x *.sh
```

### Error: PHP version too old

```bash
sudo apt-get install php8.2
```

### Error: Composer not found

```bash
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer
```

### Error: Can't connect to database

```bash
sudo service mysql start
mysql -u root -p  # Verifica credenciales
```

### Verificar instalación del proyecto

```bash
cd MiProyecto
php spark about
php spark route:list
php spark migrate:status
```

## 📞 Recursos

- [CodeIgniter 4 Docs](https://codeigniter.com/user_guide/)
- [Boilerplate GitHub](https://github.com/julio101290/boilerplate)
- [AdminLTE Docs](https://adminlte.io/docs/3.0/)

## 🎓 Próximos Pasos

1. ✅ Lee **INSTALACION.md** para comenzar
2. ✅ Ejecuta `./verify-installation.sh`
3. ✅ Crea tu primer proyecto
4. ✅ Consulta **EJEMPLOS-USO.md** para casos específicos
5. ✅ Lee **INIT-README.md** para detalles avanzados

## 💡 Tips

**Para desarrollo rápido:**
```bash
./quick-init.sh NuevoProyecto && cd NuevoProyecto && php spark serve
```

**Para producción:**
```bash
cp project-template.conf prod.conf
# Edita prod.conf con configuración de producción
./init-project.sh --config prod.conf
```

**Para múltiples clientes:**
```bash
for cliente in ClienteA ClienteB ClienteC; do
    ./quick-init.sh $cliente "${cliente,,}_db"
done
```

## 🎉 ¡Listo para Empezar!

```bash
# Verifica que todo esté bien
./verify-installation.sh

# Crea tu primer proyecto
./quick-init.sh MiPrimerProyecto

# Inicia y desarrolla
cd MiPrimerProyecto
php spark serve
```

---

**¡Feliz desarrollo con CodeIgniter 4 + Boilerplate!** 🚀
