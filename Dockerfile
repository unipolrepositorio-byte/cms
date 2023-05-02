# Use una imagen base de Node.js
FROM node:14-alpine


WORKDIR /app
COPY public /app/public
COPY ./package.json ./
COPY ./yarn.lock ./

RUN yarn install

COPY . .

EXPOSE 1337


CMD ["yarn", "start"]
