variable "region" {
  default = "us-east-2"
}

variable "ami" {
  default = "ami-0c55b159cbfafe1f0"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  type = string
}
