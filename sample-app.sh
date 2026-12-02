#!/usr/bin/env bash

docker stop sample_app
docker rm -v sample_app
docker rmi sample_app:latest

docker build -t sample_app:latest .
docker run -d --name sample_app -p 8081:8080 sample_app:latest
