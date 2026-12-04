# Proyecto final DevOps - Gestión de tareas

**Estudiante:** Daniel Londono Ruiz  
**Usuario:** estudiante12

## Descripción del proyecto

El proyecto consiste en desplegar una API para gestionar tareas, desarrollada con Python y Flask, utilizando PostgreSQL para almacenar la información.

La aplicación se ejecuta en un servidor remoto mediante Docker y Docker Compose. De esta manera, tanto la API como la base de datos funcionan en contenedores independientes y pueden comunicarse entre sí.

## Tecnologías utilizadas

Para el desarrollo y despliegue del proyecto se utilizaron las siguientes herramientas:

- Python y Flask para la API.
- PostgreSQL para la base de datos.
- Docker para la creación y ejecución de contenedores.
- Docker Compose para administrar los servicios.
- Git y GitHub para el control de versiones.
- Linux para trabajar en el servidor remoto.

## Configuración del proyecto

El proyecto cuenta con dos servicios principales.

El primero es la API, que se ejecuta en el contenedor `est12_api`. Está construida a partir del Dockerfile y utiliza el puerto 5000 internamente, el cual se encuentra publicado en el puerto 8012 del servidor.

El segundo servicio es PostgreSQL, que se ejecuta en el contenedor `est12_db`. La información se almacena en un volumen de Docker para conservar los datos aunque el contenedor se reinicie.

La base de datos no tiene un puerto publicado al exterior, ya que la API se conecta directamente a ella mediante la red interna de Docker Compose.

## Ejecución de los servicios

Para construir las imágenes e iniciar los contenedores se utiliza el siguiente comando:

```bash
docker compose up -d --build
```

Para revisar si los servicios están funcionando:

```bash
docker compose ps
```

También se pueden consultar los contenedores directamente con:

```bash
docker ps --filter "name=est12_"
```

## Variables de entorno

La configuración utiliza un archivo `.env`, donde se encuentran los datos necesarios para conectar la API con PostgreSQL, como el nombre de la base de datos, el usuario, la contraseña y el puerto de la aplicación.

Este archivo no se sube al repositorio de GitHub por seguridad. En su lugar, se deja el archivo `.env.example` como referencia para configurar el proyecto.

## Funcionamiento de la API

La API permite realizar diferentes operaciones sobre las tareas almacenadas en la base de datos.

Entre sus funciones se encuentran consultar las tareas registradas, crear nuevas tareas, modificar su información y eliminarlas.

Algunos de los endpoints disponibles son:

- `GET /`: muestra información general del servicio.
- `GET /health`: comprueba el estado de la API y la conexión con PostgreSQL.
- `GET /tareas`: permite consultar las tareas.
- `POST /tareas`: permite registrar una nueva tarea.
- `PUT /tareas/<id>`: permite modificar una tarea existente.
- `DELETE /tareas/<id>`: permite eliminar una tarea.

Para comprobar el estado del servicio se ejecutó:

```bash
curl http://localhost:8012/health
```

La respuesta obtenida confirmó que la API estaba funcionando y que la base de datos se encontraba conectada.

También se realizó una prueba creando una tarea:

```bash
curl -X POST http://localhost:8012/tareas \
-H "Content-Type: application/json" \
-d '{"titulo":"Mi primera tarea DevOps"}'
```

Después se consultaron nuevamente las tareas para comprobar que el registro había quedado almacenado correctamente.

## Acceso a la aplicación

La API se encuentra desplegada en el servidor remoto y se puede consultar mediante la siguiente dirección:

http://178.128.14.98:8012/health

## Proceso realizado en Linux

Durante el desarrollo del proyecto se utilizaron diferentes comandos para conectarse al servidor, preparar el repositorio, configurar Docker y realizar las pruebas.

Primero se estableció la conexión SSH y se preparó la carpeta de trabajo:

```bash
ssh estudiante12@178.128.14.98
mkdir -p ~/devops-final
cd ~/devops-final
```

Luego se descargó el repositorio desde GitHub y se revisaron sus archivos:

```bash
git clone https://github.com/daniel000-ing/devops-final.git .
pwd
ls -la
git remote -v
```

Después se configuraron las variables de entorno y se verificó que el archivo `.env` estuviera excluido del seguimiento de Git:

```bash
cp .env.example .env
nano .env
chmod 600 .env
git check-ignore .env
```

Se creó el archivo de Docker Compose y se comprobó que su configuración fuera válida:

```bash
nano docker-compose.yml
docker compose config --quiet
```

Una vez configurados los servicios, se construyeron y ejecutaron los contenedores:

```bash
docker compose up -d --build
docker compose ps
docker ps --filter "name=est12_"
```

Finalmente, se realizaron las pruebas de funcionamiento de la API mediante solicitudes `curl`.

## Seguridad y monitoreo

En esta parte del proyecto se incorporarán las herramientas de análisis de seguridad para revisar el código, las dependencias y la imagen de Docker.

También se implementará un proceso de monitoreo para comprobar el estado de la API y los contenedores, además de registrar los resultados en un archivo de log.

## Repositorio

El código fuente y los archivos del proyecto se encuentran en el siguiente repositorio:

https://github.com/daniel000-ing/devops-final
