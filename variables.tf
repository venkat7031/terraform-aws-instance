variable "ami_id"{
    type = string
    default = "ami-0220d79f3f480ecf5"
    description = "AMI ID of the instance"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "EC2 instance size"

    validation {
      condition = contains (["t3.micro", "t3.small", "t3.medium"], var.instance_type)
      error_message = "valid values for instance_type are: t3.micro, t3.small, t3.medium"
    }
}

    
# This is mandatory to give

variable "sg_ids" {
    type = list
    description = "perfer your security group ids"
}

variable "tag_name" {
    type = map(string)
    description = "tags of the ec2 instance"
}