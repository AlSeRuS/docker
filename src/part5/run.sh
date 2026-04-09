#!/bin/bash

export DOCKER_CONTENT_TRUST=1
docker build -t condonmi:latest .
docker images
docker save -o tmp.tar condonmi:latest
dockle -ak NGINX_GPGKEYS -ak NGINX_GPGKEY_PATH --input tmp.tar
export DOCKER_CONTENT_TRUST=0