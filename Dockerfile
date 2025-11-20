# syntax=docker/dockerfile:1

FROM node:lts-alpine
WORKDIR /app
COPY package.json yarn.lock ./
RUN npm install --production
COPY . .
CMD ["node", "src/index.js"]