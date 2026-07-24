# ---- Stage 1: build the static bundle ----
FROM node:22-alpine AS build

WORKDIR /app

# Copy manifests first so `npm ci` is cached until deps actually change
COPY src/package*.json ./

RUN npm ci

COPY src .

RUN npm run build

# ---- Stage 2: serve it ----
FROM nginx:stable-alpine

COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf

COPY --from=build /app/dist /usr/share/nginx/html