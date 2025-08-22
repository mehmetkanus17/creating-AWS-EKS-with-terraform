terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }

    # helm = {
    #   source  = "hashicorp/helm"
    #   version = ">=2.1.0"
    # }

    # eksctl = {
    #   source  = "mumoshu/eksctl"
    #   version = ">= 0.3.14"
    # }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.0.3"
    }
    # kubectl = {
    #   source  = "gavinbunney/kubectl"
    #   version = ">= 1.7.0"
    # }
  }
}

provider "aws" {
  region = local.region
}

# provider "helm" {
#   kubernetes {
#     config_path = "~/.kube/config"
#   }
# }

# provider "eksctl" {
#   config_path = "~/.kube/config"
# }

provider "kubernetes" {
  config_path = "~/.kube/config"
}

# provider "kubectl" {
#   config_path = "~/.kube/config"
# }
