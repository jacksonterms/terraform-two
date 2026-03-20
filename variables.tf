variable "cidr_block" {
  description = "List of CIDR blocks with their corresponding Name tags for VPC and subnets"
  type = list(object({
    cidr_block = string
    name       = string
  }))
}

variable "environment" {
  description = "deployment environment"
  default = "development"
  type = string
}
