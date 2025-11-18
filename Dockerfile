# Imagen base ligera
FROM python:3.8-slim

# Evita archivos .pyc y buffers
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Crear directorio de trabajo
WORKDIR /app

# Copiar requirements
COPY requirements.txt /app/

# Instalar dependencias
RUN pip install --upgrade pip && pip install -r requirements.txt

# Copiar proyecto completo
COPY . /app/

# Exponer puerto
EXPOSE 8000

# Comando para ejecutar la app con gunicorn
CMD ["gunicorn", "crud_usuarios.wsgi:application", "--bind", "0.0.0.0:8000"]
