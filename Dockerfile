# Use a lightweight Nginx image as the web server

FROM nginx:alpine

# Copy the static HTML page into Nginx's default web root

COPY index.html /usr/share/nginx/html/index.html

# Document that the container listens on port 80

EXPOSE 80