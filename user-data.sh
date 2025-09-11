#!/bin/bash
yum update -y
yum install -y git docker
systemctl enable docker
systemctl start docker
usermod -aG docker ec2-user

# Run Strapi via Docker
docker run -d --name strapi -p 1337:1337 strapi/strapi
