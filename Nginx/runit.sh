#!/bin/bash
docker run -d --name=nginx-local --rm -p 192.168.0.201:80:80  \
    -e HOSTNAME="nginxsalaserver" \
    -e TZ="Europe/Berlin" \
    -v /srv/data/docker_data/Nginx/index.html:/usr/share/nginx/html/index.html \
    -v /srv/data/docker_data/Nginx/zerofile:/usr/share/nginx/html/zerofile \
    nginx:1.31

