#!/bin/bash
yum update -y
yum install -y docker
systemctl start docker
usermod -aG docker ec2-user
systemctl enable docker
docker run -d -p 8080:80 --name nginx nginx:latest
                
