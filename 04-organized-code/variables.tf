# variables

variable "instance_type" {
  description = "Instance type to be created"
  type        = string
  #default     = "t2.nano"
}

variable "ami" {
  description = "Amazon Machine image to use"
  type        = string
  default     = "ami-0ddfba243cbee3768"

  validation {
    condition     = length(var.ami) > 4 && substr(var.ami, 0, 4) == "ami-"
    error_message = "The image_id value must be a valid AMI id, starting with \"ami-\"."

  }
}

variable "user_information" {
  type = object({
    name    = string
    address = string
  })
  sensitive = true
  default = {
    name    = "amod"
    address = "Mumbai"
  }
}

variable "region" {
  type = string
}