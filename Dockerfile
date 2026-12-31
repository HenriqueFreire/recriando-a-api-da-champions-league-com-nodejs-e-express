FROM node:26-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY tsconfig.json ./
COPY src ./src
RUN npm run dist

ENV PORT=3333
EXPOSE 3333

CMD ["node", "dist/server.js"]
