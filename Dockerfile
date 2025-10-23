FROM oraclelinux:9

RUN dnf -y install nginx && dnf clean all

WORKDIR /usr/share/nginx/html
COPY index.html /usr/share/nginx/html/index.html

# Minimal nginx.conf
RUN printf 'user nginx;\nworker_processes auto;\nerror_log /var/log/nginx/error.log warn;\npid /var/run/nginx.pid;\n\
events { worker_connections 1024; }\n\
http { include /etc/nginx/mime.types; default_type application/octet-stream; sendfile on; keepalive_timeout 65; \
server { listen 8080; server_name _; root /usr/share/nginx/html; index index.html; } }\n' > /etc/nginx/nginx.conf

EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]
