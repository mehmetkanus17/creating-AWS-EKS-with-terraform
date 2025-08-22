resource "aws_iam_role" "worker_ng_role" {
  name = "worker-ng-role"

  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
}

# IAM policy attachment to nodegroup
resource "aws_iam_role_policy_attachment" "AmazonEKSWorkerNodePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
  role       = aws_iam_role.worker_ng_role.name
}

resource "aws_iam_role_policy_attachment" "AmazonEKS_CNI_Policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  role       = aws_iam_role.worker_ng_role.name
}

resource "aws_iam_role_policy_attachment" "AmazonEC2ContainerRegistryReadOnly" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
  role       = aws_iam_role.worker_ng_role.name
}

resource "aws_iam_role_policy_attachment" "AmazonEBSCSIDriverPolicy" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
  role       = aws_iam_role.worker_ng_role.name
}

resource "aws_iam_role_policy_attachment" "AmazonEFSCSIDriverPolicy" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEFSCSIDriverPolicy"
  role       = aws_iam_role.worker_ng_role.name
}

resource "aws_iam_role_policy_attachment" "ClusterAutoscaler" {
  policy_arn = "arn:aws:iam::xxxxxxxxxxxxxxxxx:policy/ClusterAutoscaler"
  role       = aws_iam_role.worker_ng_role.name
}

# aws node group 
resource "aws_eks_node_group" "private-nodes" {
  cluster_name    = aws_eks_cluster.eks.name
  node_group_name = "private-nodes"
  node_role_arn   = aws_iam_role.worker_ng_role.arn
  taint {
    key = "node"
    value = "private"
    effect = "NO_SCHEDULE"
  }

  subnet_ids = [
    aws_subnet.private-1a.id,
    aws_subnet.private-1b.id
  ]

  capacity_type  = "ON_DEMAND"
  instance_types = ["t3a.large"]

  scaling_config {
    desired_size = var.desired_size
    min_size     = var.min_size
    max_size     = var.max_size
  }

  update_config {
    max_unavailable = 1
  }

  labels = {
    node = "kubenode02"
  }

  depends_on = [aws_eks_cluster.eks
  ]
}

resource "aws_eks_node_group" "public-nodes" {
  cluster_name    = aws_eks_cluster.eks.name
  node_group_name = "public-nodes"
  node_role_arn   = aws_iam_role.worker_ng_role.arn

  subnet_ids = [
    aws_subnet.public-1a.id,
    aws_subnet.public-1b.id
  ]

  capacity_type  = "ON_DEMAND"
  instance_types = ["t3a.large"]

  scaling_config {
    desired_size = var.desired_size
    min_size     = var.min_size
    max_size     = var.max_size

  }

  update_config {
    max_unavailable = 1
  }

  labels = {
    node = "kubenode01"
  }


  depends_on = [aws_eks_cluster.eks
  ]
}
