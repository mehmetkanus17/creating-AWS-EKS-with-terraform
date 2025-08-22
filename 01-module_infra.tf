module "infra" {
  source = "./infra/mkanusInc"

  aws_region   = local.region
  vpc_name     = "${local.inc}-vpc"
  cluster_name = "${local.cluster_name}-eks"
  desired_size = local.desired_size
  min_size     = local.min_size
  max_size     = local.max_size

}
