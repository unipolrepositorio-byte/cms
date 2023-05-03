# Use una imagen base de Node.js
FROM node:14-alpine

ARG NODE_ENV=production
ENV NODE_ENV=${NODE_ENV}

WORKDIR /app
COPY public /app/public
COPY ./package.json ./
COPY ./yarn.lock ./

RUN yarn install
RUN mkdir -p /app/public/uploads
COPY . .

EXPOSE 1337


CMD ["yarn", "develop"]
