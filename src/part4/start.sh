#!/bin/bash

gcc -o webserver server.c -lfcgi
spawn-fcgi -p 8080 ./webserver

nginx -g 'daemon off;'