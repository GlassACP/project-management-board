# Project Management Board

Una aplicación web  para gestión de proyectos construida con Ruby on Rails 8 y Docker. Permite visualizar y gestionar proyectos a través de un tablero Kanban intuitivo con modo oscuro/claro.

##  Características

- **Tablero Visual**: 4 etapas de proyectos (Propuesta, En Ejecución, Autorización de Cliente, Garantía)
- **Gestión de Prioridades**: Sistema de prioridades Alto/Medio/Bajo con colores estándar
- **Validaciones**: ETA no puede ser menor a la fecha actual
- **Modo Oscuro/Claro**: Tema adaptable con persistencia de preferencias
- **Experiencia de Usuario**: Animaciones suaves, feedback visual y navegación intuitiva
- **Dockerizado**: Entorno consistente y fácil de desplegar

## Tecnologías

- **Backend**: Ruby on Rails 8.0.3
- **Frontend**: HTML5, CSS, JavaScript
- **Base de Datos**: PostgreSQL
- **Contenedores**: Docker & Docker Compose
- **Estilos**: CSS Variables para theming

## Instalación y Ejecución

### Prerrequisitos
- Docker
- Docker Compose

### Ejecutar la aplicación
```bash
# Clonar el repositorio
git clone [tu-repositorio]
cd proyecto-tablero

# Construir y ejecutar
docker-compose build
docker-compose run --rm web bundle exec rails db:create
docker-compose run --rm web bundle exec rails db:migrate
docker-compose run --rm web bundle exec rails db:seed
docker-compose up