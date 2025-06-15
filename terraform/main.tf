locals {
    vars = yamldecode(file("${path.module}/vars/${terraform.workspace}.yaml"))
}

provider "aws" {
  region = local.vars.tags.region
}

# # Backend comentado para evitar custo fora do free tier
# terraform {
#     backend "s3" {
#         bucket         = "terraform_state-bucket"
#         key            = "bastion-host/${terraform.workspace}/terraform.tfstate"
#         region         = local.vars.aws_region
#     }
# }