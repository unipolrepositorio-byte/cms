# Use una imagen base de Node.js
FROM node:14-alpine
ENV NODE_ENV production
WORKDIR /app
COPY public /app/public
COPY ./package.json ./
COPY ./yarn.lock ./
RUN yarn install
RUN mkdir -p /app/public/uploads
RUN yarn build
COPY . .
EXPOSE 1337

CMD ["yarn", "start"]
