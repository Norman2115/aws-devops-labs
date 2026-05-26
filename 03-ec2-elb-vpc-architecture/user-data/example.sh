#!/bin/bash

sudo yum update -y
sudo yum install -y httpd
sudo systemctl enable httpd
sudo systemctl start httpd

AVAILABILITY_ZONE=$(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)
echo "Availability Zone: $AVAILABILITY_ZONE" >> /var/www/html/index.html

EC2_IP=$(curl http://169.254.169.254/latest/meta-data/local-ipv4)
echo "EC2 IP: $EC2_IP" >> /var/www/html/index.html
