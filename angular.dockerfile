FROM node@sha256:fb4cd12c85ee03686f6af5362a0b0d56d50c58a04632e6c0fb8363f609372293 AS build
WORKDIR /frontend

COPY frontend/package*.json ./
RUN npm ci

COPY frontend/ .
RUN npx ng build --configuration production

# Normalize the output location, whatever the project name or builder
RUN mkdir /out && (cp -r dist/*/browser/. /out/ 2>/dev/null || cp -r dist/*/. /out/)
RUN ls -la /out

FROM nginx:1.27-alpine
COPY frontend/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /out /usr/share/nginx/html
EXPOSE 80
