# AResource: aws_ec2_instance_state
## Provides an EC2 instance state resource. This allows managing an instance power state.

resource "aws_ec2_instance_state" "ec2_private_state" {
  for_each = module.ec2_private

  instance_id = each.value.id
  state       = "running"
  # state       = "stopped"
}