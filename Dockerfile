FROM node:26-alpine

WORKDIR /app

COPY package*.json ./
COPY src ./src

CMD ["node", "dist/server.js"]
