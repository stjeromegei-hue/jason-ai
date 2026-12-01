FROM node:22-alpine AS build
WORKDIR /app
COPY package.json tsconfig.json ./
COPY src ./src
COPY migrations ./migrations
COPY test ./test
COPY deploy ./deploy
COPY .env.production.example DEPLOYMENT-PRODUCTION-21800.md ./
RUN npm install --ignore-scripts && npm run build && npm test
FROM node:22-alpine
WORKDIR /app
COPY --from=build /app/dist ./dist
COPY --from=build /app/migrations ./migrations
COPY --from=build /app/node_modules ./node_modules
COPY package.json ./
ENV NODE_ENV=production PORT=3000
EXPOSE 3000
CMD ["node","dist/ui-server.js"]

