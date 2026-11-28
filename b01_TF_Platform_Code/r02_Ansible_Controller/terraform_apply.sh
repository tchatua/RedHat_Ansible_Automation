ansible_security_group_id = "sg-0beff836f55a3b1d6"
ansible_security_group_name = "Ansible-Controller-SG-20261128031628956200000001"
ansible_security_group_vpc_id = "vpc-05227c50879497cfd"
ec2_ansible_arn = "arn:aws:ec2:us-east-2:088354478627:instance/i-037b49d03f676f880"
ec2_ansible_availability_zone = "us-east-2a"
ec2_ansible_capacity_reservation_specification = tolist([
  {
    "capacity_reservation_preference" = "open"
    "capacity_reservation_target" = tolist([])
  },
])
ec2_ansible_ebs_block_device = toset([])
ec2_ansible_ephemeral_block_device = toset([])
ec2_ansible_id = "i-037b49d03f676f880"
ec2_ansible_instance_state = "running"
ec2_ansible_primary_network_interface_id = "eni-0f02ea2fc055a8288"
ec2_ansible_private_dns = "ip-10-0-1-51.us-east-2.compute.internal"
ec2_ansible_public_dns = "ec2-52-14-171-213.us-east-2.compute.amazonaws.com"
ec2_ansible_public_ip = "52.14.171.213"
ec2_ansible_root_block_device = tolist([
  {
    "delete_on_termination" = true
    "device_name" = "/dev/sda1"
    "encrypted" = false
    "iops" = 3000
    "kms_key_id" = ""
    "tags" = tomap({})
    "tags_all" = tomap({})
    "throughput" = 125
    "volume_id" = "vol-092b993a03254439f"
    "volume_size" = 10
    "volume_type" = "gp3"
  },
])
ec2_ansible_tags_all = tomap({
  "Name" = "Genesis-dev-Ansible"
  "name" = "Genesis-dev"
})
