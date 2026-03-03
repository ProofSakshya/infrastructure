# Placeholder for AWS Nitro Enclaves Infrastructure setup

provider "aws" {
  region = "us-east-1"
}

# Example EC2 Instance configuration for Nitro Enclaves
resource "aws_instance" "tee_enclave_host" {
  ami           = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 AMI
  instance_type = "m5.xlarge"
  
  enclave_options {
    enabled = true
  }

  tags = {
    Name = "sakshya-gateway-tee"
  }
}
