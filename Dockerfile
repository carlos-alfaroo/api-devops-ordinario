# Imagen base oficial de Node.js sobre Alpine Linux (ligera)
FROM node:22-alpine

# Carpeta de trabajo dentro del contenedor
WORKDIR /app

# Primero solo las dependencias, para aprovechar la caché de Docker
COPY package*.json ./
RUN npm ci --omit=dev

# Después el código de la API
COPY . .

# Puerto en el que escucha Express (en la nube se usa la variable PORT)
EXPOSE 3000

# Comando de arranque del contenedor
CMD ["node", "index.js"]
