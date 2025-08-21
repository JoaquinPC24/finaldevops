# Imagen base
FROM node:18

# Directorio de trabajo
WORKDIR /app

# Copiar dependencias
COPY package*.json ./
RUN npm install --production

# Copiar app
COPY . .

# Exponer puerto
EXPOSE 3000

# Ejecutar app
CMD ["npm", "start"]
