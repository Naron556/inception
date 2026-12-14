FROM alpine:3.20
RUN apk add --no-cache nginx
COPY index.html /var/lib/nginx/html/index.html
COPY conf/nginx.conf /etc/nginx/http.d/default.conf
RUN mkdir -p /run/nginx
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
