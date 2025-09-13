# Usa una imagen base de Python
FROM python:3.11-slim

# Establece el directorio de trabajo
WORKDIR /app

# Copia el archivo de requerimientos
COPY backend/requirements.txt .

# Instala las dependencias
RUN pip install --no-cache-dir -r requirements.txt

# Copia el resto del código de tu aplicación
COPY backend/guia ./guia/
COPY backend/guia_telefonica ./guia_telefonica/
COPY backend/manage.py .

# Expone el puerto en el que se ejecutará la aplicación
EXPOSE 80

# Comando para ejecutar la migración de la base de datos y luego iniciar el servidor
CMD ["sh", "-c", "python manage.py migrate && python manage.py runserver 0.0.0.0:80"]
