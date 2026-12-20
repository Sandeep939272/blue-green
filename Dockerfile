
FROM nginx:latest

ARG APP_FOLDER

COPY ${APP_FOLDER}/index.html /usr/share/nginx/html/index.html

EXPOSE 80

