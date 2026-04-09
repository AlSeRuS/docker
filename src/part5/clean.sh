#!/bin/bash

docker stop tmp
docker rm tmp
docker rmi -f condonmi:latest
rm tmp.tar