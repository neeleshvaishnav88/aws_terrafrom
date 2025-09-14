variable "AWS_REGION" {
    type = string
    default = "us-east-1"
}
variable "yees" {
    type = string
    default = "ami-0c02fb46bb6ea07a4"
}
variable "PUBLIC_KEY_PATH" {
    type = string
    default = "C:\\Users\\Webkorps\\.ssh\\id_ed25519.pub"
}

variable "PRIVATE_KEY_PATH" {
    type = string
    default = "C:\\Users\\Webkorps\\.ssh\\id_ed25519"
}

variable "EC2_USER" {
    type = string
    default = "ganeshji"
}

variable "allowed_ssh_cidr" {
  type    = string
  default = "0.0.0.0/0"
}