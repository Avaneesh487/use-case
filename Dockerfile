#Build stage
FROM node:20-slim AS build

WORKDIR /app

COPY package*.json .

RUN npm install

COPY . .

RUN npm run build:prod


#Production stage
FROM node:20-slim AS production
ENV NODE_ENV production
USER node

WORKDIR /app

COPY package*.json .

RUN npm ci --only=production

COPY --from=build /app/dist ./dist

CMD ["node", "dist/src/server.js"]
