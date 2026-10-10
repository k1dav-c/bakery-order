# 先用 Node 編譯，再交給 Nginx 提供靜態檔
FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx:alpine
# vite base 為 /bakery-order/，放在相同子路徑下資源才會對得上
COPY --from=build /app/dist /usr/share/nginx/html/bakery-order
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
