FROM nginx:alpine

# Сайт MOISEEVA — статические файлы, отдаём через nginx
COPY design/moiseeva-site/ /usr/share/nginx/html/

# SPA-подобное поведение не нужно, но 404 отдаём как страницу сайта
RUN printf 'server {\n\
  listen 80;\n\
  server_name _;\n\
  root /usr/share/nginx/html;\n\
  index index.html;\n\
  location / { try_files $uri $uri/ =404; }\n\
  error_page 404 /index.html;\n\
  location ~* \\.(png|jpg|jpeg|svg|webp|css|js|woff2?)$ { expires 7d; }\n\
}\n' > /etc/nginx/conf.d/default.conf

EXPOSE 80
