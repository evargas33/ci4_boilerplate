# 🚀 CodeIgniter 4 + Boilerplate - Inicializador de Proyectos

Sistema automatizado para crear proyectos CodeIgniter 4 con el boilerplate de julio101290 preconfigurado.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![PHP Version](https://img.shields.io/badge/php-%3E%3D8.2-brightgreen.svg)
![CodeIgniter](https://img.shields.io/badge/CodeIgniter-4.7%2B-orange.svg)

## 📋 Descripción

Herramienta que automatiza completamente la creación de proyectos CodeIgniter 4 con:
- ✅ Sistema de autenticación (julio101290/auth)
- ✅ Panel administrativo (julio101290/boilerplate)
- ✅ Tema AdminLTE 3
- ✅ Roles y permisos (RBAC)
- ✅ Usuarios de prueba
- ✅ Base de datos configurada

## 🎯 Características

- **Instalación 100% Automatizada** - Sin configuración manual
- **Múltiples Modos** - Rápido, interactivo o por archivo de configuración
- **Validación del Sistema** - Verifica requisitos antes de instalar
- **Configuración Completa** - Todo listo para empezar a desarrollar
- **Documentación Extensa** - Guías y ejemplos incluidos

## 🚀 Inicio Rápido

### 1. Clonar el Repositorio

```bash
git clone https://github.com/tu-usuario/ci4-boilerplate-initializer.git
cd ci4-boilerplate-initializer
```

### 2. Verificar Sistema

```bash
./verify-installation.sh
```

### 3. Crear Proyecto

**Modo Rápido:**
```bash
./quick-init.sh MiProyecto
```

**Modo Interactivo:**
```bash
./init-project.sh
```

### 4. Iniciar Proyecto

```bash
cd MiProyecto
php spark serve
```

Accede a: `http://localhost:8080/admin`

**Credenciales por defecto:**
- Admin: `admin` / `super-admin`
- User: `user` / `super-user`

## 📦 Contenido

| Archivo | Descripción |
|---------|-------------|
| `init-project.sh` | Script principal de instalación completa |
| `quick-init.sh` | Script de instalación rápida |
| `verify-installation.sh` | Verificador de requisitos |
| `project-template.conf` | Plantilla de configuración |
| `INSTALACION.md` | Guía de inicio rápido |
| `INIT-README.md` | Documentación completa |
| `EJEMPLOS-USO.md` | Casos de uso y ejemplos |

## 🛠️ Requisitos

- **PHP** >= 8.2
- **Composer** (última versión)
- **MySQL/MariaDB** >= 5.7 / 10.x
- **Extensiones PHP:** intl, mbstring, json, curl, mysqlnd

### Instalación de Requisitos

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

## 💻 Uso

### Instalación Rápida

```bash
./quick-init.sh NombreProyecto [nombre_bd] [usuario_bd] [password_bd]
```

**Ejemplos:**
```bash
./quick-init.sh MiApp
./quick-init.sh MiApp miapp_db
./quick-init.sh MiApp miapp_db root secreto
```

### Instalación Interactiva

```bash
./init-project.sh
```

El script te guiará paso a paso solicitando:
- Nombre del proyecto
- Configuración de base de datos
- URL base de la aplicación
- Opciones de instalación

### Instalación con Configuración

```bash
# 1. Copiar plantilla
cp project-template.conf mi-proyecto.conf

# 2. Editar configuración
nano mi-proyecto.conf

# 3. Ejecutar instalación
./init-project.sh --config mi-proyecto.conf
```

## 🎨 Componentes Instalados

| Componente | Versión | Descripción |
|------------|---------|-------------|
| CodeIgniter 4 | 4.7+ | Framework PHP |
| julio101290/boilerplate | 1.5+ | Panel administrativo |
| julio101290/auth | 1.0+ | Sistema de autenticación |
| AdminLTE | 3.x | Tema de administración |
| Bootstrap | 4.x | Framework CSS |
| Font Awesome | 5.x | Librería de iconos |

## 📚 Documentación

- **[INSTALACION.md](INSTALACION.md)** - Guía de inicio rápido
- **[INIT-README.md](INIT-README.md)** - Documentación completa del sistema
- **[EJEMPLOS-USO.md](EJEMPLOS-USO.md)** - 10+ ejemplos de casos de uso

## 🔧 Configuración

### Personalizar Tema

Edita `app/Config/Boilerplate.php`:

```php
public $appName = 'Mi Aplicación';

public $theme = [
    'sidebar' => [
        'links' => [
            'bg' => 'blue', // blue, red, green, purple, etc.
        ],
    ],
];
```

### Configurar Base URL

Edita `.env`:

```bash
app.baseURL = 'http://tu-dominio.com/'
```

## 🗂️ Estructura del Proyecto Generado

```
MiProyecto/
├── app/
│   ├── Config/
│   │   ├── Auth.php          ✓ Configurado
│   │   ├── Boilerplate.php   ✓ Configurado
│   │   ├── Database.php      ✓ Configurado
│   │   └── Filters.php       ✓ Configurado
│   ├── Controllers/
│   ├── Entities/
│   │   └── User.php          ✓ Creado
│   └── Models/
├── public/
│   └── uploads/              ✓ Creado
├── vendor/
│   └── julio101290/
│       ├── boilerplate/      ✓ Instalado
│       └── auth/             ✓ Instalado
├── .env                      ✓ Configurado
└── spark
```

## 🔐 Seguridad

### Usuarios por Defecto

⚠️ **IMPORTANTE:** Cambia estas contraseñas inmediatamente después de la instalación:

- `admin` / `super-admin` - Acceso completo
- `user` / `super-user` - Acceso básico

### Checklist de Seguridad para Producción

- [ ] Cambiar contraseñas por defecto
- [ ] Generar encryption key: `php spark key:generate`
- [ ] Configurar `CI_ENVIRONMENT = production` en `.env`
- [ ] Habilitar HTTPS
- [ ] Configurar permisos restrictivos de archivos
- [ ] Revisar configuración de CORS
- [ ] Deshabilitar debug mode

## 🐛 Solución de Problemas

### Error: Permission denied

```bash
chmod +x *.sh
```

### Error: PHP version too old

```bash
php -v  # Verifica versión actual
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

## 💡 Ejemplos de Uso

### Desarrollo Local

```bash
./quick-init.sh MiApp && cd MiApp && php spark serve
```

### Múltiples Proyectos

```bash
./quick-init.sh ClienteA clientea_db
./quick-init.sh ClienteB clienteb_db
./quick-init.sh ClienteC clientec_db
```

### Proyecto de Producción

```bash
cp project-template.conf produccion.conf
# Edita produccion.conf con datos de producción
./init-project.sh --config produccion.conf
```

Ver más ejemplos en [EJEMPLOS-USO.md](EJEMPLOS-USO.md)

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📝 Changelog

### v1.0.0 (2024)
- Versión inicial
- Instalación automatizada completa
- Modo interactivo y rápido
- Soporte para archivo de configuración
- Validación de sistema
- Documentación completa

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo [LICENSE](LICENSE) para más detalles.

## 🙏 Agradecimientos

- [CodeIgniter 4 Team](https://codeigniter.com/)
- [julio101290](https://github.com/julio101290) - Por el Boilerplate
- [agungsugiarto](https://github.com/agungsugiarto) - Boilerplate original
- Comunidad de CodeIgniter

## 📞 Contacto

- GitHub: [@tu-usuario](https://github.com/tu-usuario)
- Email: tu-email@ejemplo.com

## 🌟 Muestra tu Apoyo

Si este proyecto te ha sido útil, dale una ⭐️

---

**Creado con ❤️ para la comunidad de CodeIgniter**
