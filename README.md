Proyecto final DevOps - Gestión de tareas

Estudiante: Daniel Londono Ruiz  
Usuario: estudiante12


1-Descripción del proyecto:

El proyecto consiste principalmente en desplegar una API para gestionar tareas, desarrollada con Python y Flask, utilizando PostgreSQL para almacenar 
la información. La aplicación se ejecuta en un servidor remoto mediante Docker y Docker Compose. 
De esta manera, tanto la API como la base de datos funcionan en contenedores independientes y pueden comunicarse entre sí.


2-Tecnologías utilizadas:

- Python y Flask para desarrollar la API.

- PostgreSQL para almacenar la información.

- Docker para crear y ejecutar los contenedores.

- Docker Compose para administrar los servicios.

- Git y GitHub para el control de versiones.

- Linux para trabajar en el servidor remoto.

- Gitleaks para detectar posibles secretos expuestos en el repositorio.

- Semgrep para analizar el código fuente.

- Syft para generar el inventario de componentes de software (SBOM).

- Trivy para analizar vulnerabilidades en la imagen de Docker.

- Hadolint para revisar buenas prácticas en el Dockerfile.

- Bash para automatizar los análisis de seguridad y el monitoreo.


3-Configuración del proyecto:

El proyecto está configurado con dos servicios principales. El primero es la API, que se ejecuta en el contenedor est12_api y está construida 
a partir del Dockerfile. Utiliza el puerto 5000 internamente, el cual se encuentra publicado en el puerto 8012 del servidor.
El segundo servicio es PostgreSQL, que se ejecuta en el contenedor est12_db. La información se almacena en un volumen de Docker para conservar los 
datos aunque el contenedor se reinicie.La base de datos no tiene un puerto publicado al exterior, ya que la API se conecta directamente a ella 
mediante la red interna de Docker Compose.

4-Ejecución de los servicios:

- Para construir las imágenes e iniciar los contenedores se utilizó el siguiente comando:

docker compose up -d --build

- Para revisar si los servicios están funcionando:

docker compose ps

- También se pueden consultar los contenedores directamente con:

docker ps --filter "name=est12_"

- Para comprobar que la API responde correctamente:

curl http://localhost:8012/health


5-Seguridad del proyecto:

Se creó el archivo seguridad.sh para automatizar los análisis de seguridad utilizando las cinco herramientas configuradas.
Gitleaks revisa el repositorio en busca de posibles secretos expuestos. Semgrep analiza el código fuente, Syft genera el inventario de componentes, 
Trivy revisa las vulnerabilidades de la imagen de Docker y Hadolint analiza el Dockerfile.Los resultados de estos análisis se guardan en la 
carpeta reportes/, donde se encuentran los archivos generados por cada herramienta.

6-Monitoreo:

Dentro del mismo archivo seguridad.sh se implementó la función monitorear, encargada de comprobar si la API responde correctamente, 
revisar el estado de los contenedores y mostrar sus últimos registros.

- Para ejecutar el monitoreo se utiliza:

./seguridad.sh monitorear

Los resultados se guardan en el archivo monitoreo.log, incluyendo la fecha en la que se realiza cada revisión.


7-Acceso a la API:

El proyecto se encuentra desplegado en el servidor remoto y se puede consultar mediante la siguiente dirección:

http://178.128.14.98:8012/health


8-Repositorio:

El código fuente y los archivos utilizados para el desarrollo y despliegue del proyecto se encuentran en GitHub:

https://github.com/daniel000-ing/devops-final
