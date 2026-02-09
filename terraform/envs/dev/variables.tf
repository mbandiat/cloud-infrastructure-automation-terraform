variable "aws_region" { type = string }
variable "env_name" { type = string }

variable "vpc_cidr" { type = string }

variable "public_subnets" {
  type = map(object({
    cidr = string
    az   = string
  }))
}

variable "ami_id" { type = string }
variable "instance_type" { type = string }

variable "enable_http" {
  type    = bool
  default = false
}

variable "allowed_http_cidrs" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}
