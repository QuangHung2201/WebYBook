# ---- Build stage ----
FROM node:20-alpine AS build
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

ARG VITE_DATA_SOURCE=api
ARG VITE_AUTH_DATA_SOURCE=api
ARG VITE_API_BASE_URL=/api/v1
ARG VITE_APP_NAME=WebYBook
ARG VITE_APP_DESCRIPTION="Nhà sách trực tuyến"
ENV VITE_DATA_SOURCE=$VITE_DATA_SOURCE \
    VITE_AUTH_DATA_SOURCE=$VITE_AUTH_DATA_SOURCE \
    VITE_API_BASE_URL=$VITE_API_BASE_URL \
    VITE_APP_NAME=$VITE_APP_NAME \
    VITE_APP_DESCRIPTION=$VITE_APP_DESCRIPTION

RUN npm run build

# ---- Runtime stage ----
FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
