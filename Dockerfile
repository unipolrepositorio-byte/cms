# Use una imagen base de Node.js
FROM node:14-alpine


# Establece el directorio de trabajo
WORKDIR /app

# Copia los archivos package.json y package-lock.json
COPY ./package.json ./
COPY ./yarn.lock ./

# Instala las dependencias del proyecto
RUN yarn install

# Copia el resto de los archivos del proyecto
COPY . .

# Expone el puerto en el que se ejecutará Strapi (por defecto 1337)
EXPOSE 1337


CMD ["yarn", "develop"]
