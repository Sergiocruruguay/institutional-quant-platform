FROM python:3.11-slim

# Creamos la carpeta de trabajo
WORKDIR /workspace

# Instalamos herramientas del sistema necesarias
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    git \
    && rm -rf /var/lib/apt/lists/*

# Copiamos la lista de dependencias
COPY requirements.txt .

# Instalamos las librerías de Python
RUN pip install --no-cache-dir -r requirements.txt

# Mantenemos el contenedor vivo para Codespaces
CMD ["sleep", "infinity"]
