//provider "aws" {
//  region = "us-east-2"
//}

variable "instance_name" {
  type    = string
  default = "sm-live-test-instance"
}

variable "ami_id" {
  type    = string
  //default = "ami-0735c191cf914754d"
  default = "ami-0c5ddb3560e768732"
}

variable "instance_type" {
  type    = string
  default = "t3.small"
}

variable "key_name" {
  type    = string
  default = "sm-key1"
  //default = "techiescamp"
}

variable "security_group_ids" {
  type    = list(string)
  //default = ["sg-01ce819e8d65269f0"]
  default = ["sg-03f456a6a9a5288d3"]
}

variable "instance_count" {
  type    = number
  default = 1
}

variable "subnet_ids" {
  type    = list(string)
  //default = ["subnet-058a7514ba8adbb07", "subnet-0dbcd1ac168414927", "subnet-032f5077729435858"]
  default = ["subnet-0d67594ca9f2b86fa", "subnet-06a24885fb45ca5ba", "subnet-063c024eeed5fb99a"]

}

variable "inbound_from_port" {
  type    = list(string)
  default = ["80", "80", "80"]
}

variable "inbound_to_port" {
  type    = list(string)
  default = ["80", "80", "80"]
}

variable "inbound_protocol" {
  type    = list(string)
  default = ["TCP", "TCP", "TCP"]
}

variable "inbound_cidr" {
  type    = list(string)
  default = ["10.2.20.0/22", "10.2.28.0/22", "10.2.24.0/22"]
}

variable "outbound_from_port" {
  type    = list(string)
  default = ["32768", "32768", "32768"]
}

variable "outbound_to_port" {
  type    = list(string)
  default = ["61000", "61000", "61000"]
}

variable "outbound_protocol" {
  type    = list(string)
  default = ["TCP", "TCP", "TCP"]
}

variable "outbound_cidr" {
  type    = list(string)
  default = ["10.2.20.0/22", "10.2.28.0/22", "10.2.24.0/22"]
}
