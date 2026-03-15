FROM nginx:alpine
RUN apk add --no-cache apache2-utils && \
    htpasswd -bc /etc/nginx/.htpasswd francois francois
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
