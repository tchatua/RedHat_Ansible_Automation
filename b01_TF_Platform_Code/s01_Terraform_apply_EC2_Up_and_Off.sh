#!/bin/bash

cd r02_Ansible_Controller
terraform apply --auto-approve
echo "################################################"
echo "Ansible Controller Apply"
echo "################################################"

cd ../r03_01_Private_EC2_Instances_RedHat
terraform apply --auto-approve
echo "################################################"
echo "RedHat EC2 Instances Apply"
echo "################################################"


cd ../r03_02_Private_EC2_Instances_Ubuntu
terraform apply --auto-approve
echo "################################################"
echo "Ubuntu EC2 Instances Apply"
echo "################################################"




