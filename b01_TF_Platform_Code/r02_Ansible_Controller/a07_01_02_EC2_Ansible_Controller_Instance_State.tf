# AResource: aws_ec2_instance_state
## Provides an EC2 instance state resource. This allows managing an instance power state.

resource "aws_ec2_instance_state" "ansible_controller_state" {
  instance_id = module.ec2_ansible.id
  state       = "running"
  # state       = "stopped"
}
