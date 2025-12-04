# Usa la imagen oficial de PostgreSQL
FROM postgres:15

# Variables recomendadas (puedes sobrescribirlas al ejecutar el contenedor)
ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=postgres
ENV POSTGRES_DB=mi_base_de_datos
# Copia el script SQL al directorio de inicialización de PostgreSQL
COPY init.sql /docker-entrypoint-initdb.d/
COPY save_data.sql /docker-entrypoint-initdb.d/
# PostgreSQL ejecutará automáticamente los scripts en /docker-entrypoint-initdb.d/
# durante la inicialización del contenedor si la base de datos está vacía.