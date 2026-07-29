#!/bin/bash
# Servidor web mínimo para iv-app (subred privada, detrás del ALB).
# Sirve la página y el endpoint /health que consulta el health check del ALB.
dnf install -y nginx
echo '<h1>Infraestructura Viva - iv-app</h1><p>Servicio activo</p>' > /usr/share/nginx/html/index.html
echo 'ok' > /usr/share/nginx/html/health
systemctl enable --now nginx
