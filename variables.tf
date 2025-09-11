variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-00ca32bbc84273381" # Replace with valid region-specific AMI
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  
}
