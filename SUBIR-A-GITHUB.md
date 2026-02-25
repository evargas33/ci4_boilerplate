# 📤 Guía para Subir a GitHub

Esta guía te ayudará a subir el sistema de inicialización a tu cuenta de GitHub.

## 🔧 Opción 1: Crear Repositorio Nuevo en GitHub (Recomendado)

### 1. Crear Repositorio en GitHub

1. Ve a https://github.com/new
2. Configura el repositorio:
   - **Nombre:** `ci4-boilerplate-initializer` (o el que prefieras)
   - **Descripción:** `Automated initializer for CodeIgniter 4 projects with julio101290/boilerplate`
   - **Visibilidad:** Público o Privado
   - **NO** marques "Add a README file"
   - **NO** agregues .gitignore
   - **NO** agregues licencia (ya tenemos)
3. Click en "Create repository"

### 2. Conectar y Subir

Copia y ejecuta estos comandos desde el directorio del proyecto:

```bash
cd /var/www/html/ci4-boilerplate-initializer

# Conectar con tu repositorio de GitHub
git remote add origin https://github.com/TU-USUARIO/ci4-boilerplate-initializer.git

# Subir el código
git push -u origin main
```

### 3. Verificar

Visita tu repositorio en GitHub y verifica que todos los archivos estén ahí.

---

## 🔐 Opción 2: Usar SSH (Si tienes SSH configurado)

```bash
cd /var/www/html/ci4-boilerplate-initializer

# Conectar con SSH
git remote add origin git@github.com:TU-USUARIO/ci4-boilerplate-initializer.git

# Subir el código
git push -u origin main
```

---

## 🎨 Personalizar README para GitHub

Antes de subir, puedes personalizar el README.md:

```bash
cd /var/www/html/ci4-boilerplate-initializer
nano README.md
```

Cambia:
- `tu-usuario` por tu nombre de usuario de GitHub
- `tu-email@ejemplo.com` por tu email
- Agrega tu información de contacto
- Personaliza la descripción si lo deseas

Después de editar:

```bash
git add README.md
git commit -m "Update README with personal information"
git push
```

---

## 📝 Agregar Badges al README

Puedes agregar badges personalizados al principio del README.md:

```markdown
![License](https://img.shields.io/badge/license-MIT-blue.svg)
![PHP Version](https://img.shields.io/badge/php-%3E%3D8.2-brightgreen.svg)
![CodeIgniter](https://img.shields.io/badge/CodeIgniter-4.7%2B-orange.svg)
![GitHub Stars](https://img.shields.io/github/stars/TU-USUARIO/ci4-boilerplate-initializer?style=social)
![GitHub Forks](https://img.shields.io/github/forks/TU-USUARIO/ci4-boilerplate-initializer?style=social)
```

---

## 🏷️ Crear Releases (Tags)

Para crear una versión v1.0.0:

```bash
cd /var/www/html/ci4-boilerplate-initializer

# Crear tag
git tag -a v1.0.0 -m "Release v1.0.0 - Initial stable version"

# Subir tag
git push origin v1.0.0
```

Luego en GitHub:
1. Ve a tu repositorio
2. Click en "Releases"
3. Click en "Create a new release"
4. Selecciona el tag v1.0.0
5. Agrega descripción de cambios
6. Publica el release

---

## 🌐 Configurar GitHub Pages (Opcional)

Si quieres una página web para el proyecto:

1. Ve a Settings > Pages
2. Source: Deploy from a branch
3. Branch: main
4. Folder: / (root)
5. Save

Tu documentación estará en: `https://TU-USUARIO.github.io/ci4-boilerplate-initializer/`

---

## 🔄 Actualizar el Repositorio en el Futuro

Cuando hagas cambios:

```bash
cd /var/www/html/ci4-boilerplate-initializer

# Ver cambios
git status

# Agregar archivos modificados
git add .

# Crear commit
git commit -m "Descripción de los cambios"

# Subir a GitHub
git push
```

---

## 🤝 Configurar para Colaboración

### Agregar Colaboradores

1. Ve a Settings > Collaborators
2. Agrega usuarios que puedan contribuir

### Configurar Branch Protection

1. Ve a Settings > Branches
2. Add rule
3. Branch name pattern: `main`
4. Activa:
   - Require pull request reviews before merging
   - Require status checks to pass before merging

### Agregar Templates

Crea `.github/ISSUE_TEMPLATE/bug_report.md`:

```markdown
---
name: Bug report
about: Create a report to help us improve
---

**Describe the bug**
A clear description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior.

**Expected behavior**
What you expected to happen.

**System Information:**
- OS: [e.g. Ubuntu 22.04]
- PHP Version: [e.g. 8.2]
- Installation mode: [quick-init.sh or init-project.sh]
```

---

## 📊 Agregar GitHub Actions (CI/CD)

Crea `.github/workflows/test.yml`:

```yaml
name: Tests

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
    - uses: actions/checkout@v2

    - name: Setup PHP
      uses: shivammathur/setup-php@v2
      with:
        php-version: '8.2'
        extensions: intl, mbstring, json, curl

    - name: Verify Installation Script
      run: |
        chmod +x verify-installation.sh
        ./verify-installation.sh || true
```

---

## 📈 Estadísticas del Repositorio

Después de subir, puedes ver:

- **Insights** - Estadísticas de commits, contributors
- **Traffic** - Vistas, clones, visitantes
- **Community** - Checklist de archivos recomendados

---

## ✅ Checklist Final

Antes de subir:

- [ ] Personalizar README.md con tu información
- [ ] Verificar que todos los scripts funcionen
- [ ] Actualizar email y contactos
- [ ] Agregar descripción del repositorio en GitHub
- [ ] Agregar topics/tags relevantes: `codeigniter4`, `php`, `boilerplate`, `adminlte`
- [ ] Escribir una buena descripción del repositorio

Después de subir:

- [ ] Verificar que todos los archivos se subieron
- [ ] Probar el clone en otra ubicación
- [ ] Compartir el repositorio
- [ ] Agregar a Packagist si planeas distribuirlo vía Composer

---

## 🎯 URLs Útiles

Después de subir, tendrás:

- **Repositorio:** `https://github.com/TU-USUARIO/ci4-boilerplate-initializer`
- **Clone HTTPS:** `https://github.com/TU-USUARIO/ci4-boilerplate-initializer.git`
- **Clone SSH:** `git@github.com:TU-USUARIO/ci4-boilerplate-initializer.git`
- **Issues:** `https://github.com/TU-USUARIO/ci4-boilerplate-initializer/issues`
- **Pull Requests:** `https://github.com/TU-USUARIO/ci4-boilerplate-initializer/pulls`

---

## 🚀 Promocionar tu Proyecto

1. Compártelo en:
   - [Reddit r/PHP](https://reddit.com/r/PHP)
   - [Reddit r/codeigniter](https://reddit.com/r/codeigniter)
   - [CodeIgniter Forum](https://forum.codeigniter.com)
   - Twitter/X con hashtags #CodeIgniter #PHP
   - LinkedIn

2. Agrégalo a:
   - [Awesome CodeIgniter](https://github.com/codeigniter4/awesome-codeigniter)
   - [Awesome PHP](https://github.com/ziadoz/awesome-php)

---

**¿Necesitas ayuda?** Consulta la [documentación de GitHub](https://docs.github.com/)


