locals {
  vars = yamldecode(file("${path.module}/vars/${terraform.workspace}.yaml"))
}

provider "aws" {
  region = local.vars.tags.region
}

# # Block do backend em s3 comentado para evitar gastos fora do free tier
# terraform {
#     backend "s3" {
#         bucket         = "terraform_state-bucket"
#         key            = "bastion-host/${terraform.workspace}/terraform.tfstate"
#         region         = local.vars.aws_region
#     }
# }