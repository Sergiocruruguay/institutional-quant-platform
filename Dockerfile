# Usamos una versión ligera de Python para que sea rápido
FROM python:3.11-slim

# Configuramos la carpeta de trabajo dentro del contenedor
WORKDIR /app

# Instalamos herramientas del sistema necesarias para la base de datos
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Copiamos la lista de compras y la instalamos
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiamos todo nuestro código al contenedor
COPY . .

# Le decimos a Docker que este contenedor usará el puerto 8000
EXPOSE 8000
