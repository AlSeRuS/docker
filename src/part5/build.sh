#!/bin/bash

docker build -t condonmi:latest .
docker images
docker run -d -p 80:81 --name tmp condonmi:latest
docker ps
echo "****proverka******"
read symbol
curl localhost:80/