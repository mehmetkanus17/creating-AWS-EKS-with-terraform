resource "aws_iam_role" "cluster_role" {
  name    = var.cluster_name
  tags = {
    tag-key = "eks-cluster-demo1"
  }

  assume_role_policy = <<POLICY
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Principal": {
                "Service": [
                    "eks.amazonaws.com"
                ]
            },
            "Action": "sts:AssumeRole"
        }
    ]
}
POLICY
}

resource "aws_iam_role_policy_attachment" "AmazonEKSClusterPolicy" {
  role       = aws_iam_role.cluster_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"

  depends_on = [aws_iam_role.cluster_role
  ] 
}

resource "aws_eks_cluster" "eks" {
  name     = var.cluster_name
  role_arn = aws_iam_role.cluster_role.arn

  vpc_config {
    subnet_ids = [
      aws_subnet.private-1a.id,
      aws_subnet.private-1b.id,
      aws_subnet.public-1a.id,
      aws_subnet.public-1b.id

    ]
  }

  depends_on = [aws_subnet.public-1a,
                aws_subnet.public-1b,
                aws_subnet.private-1a,
                aws_subnet.private-1b
  ]
}

# aws vpc-cni
resource "aws_eks_addon" "vpc_cni" {
  cluster_name = aws_eks_cluster.eks.name
  addon_name   = "vpc-cni"

  depends_on = [aws_eks_cluster.eks
  ]
}

# Kube-proxy Addon
resource "aws_eks_addon" "kube_proxy" {
  cluster_name    = aws_eks_cluster.eks.name
  addon_name      = "kube-proxy"

  depends_on = [aws_eks_cluster.eks
  ]
}

# CoreDNS Addon
resource "aws_eks_addon" "coredns" {
  cluster_name    = aws_eks_cluster.eks.name
  addon_name      = "coredns"
  addon_version   = "v1.11.1-eksbuild.9"
  resolve_conflicts_on_update = "PRESERVE"

  depends_on = [aws_eks_cluster.eks
  ]
}

# Amazon EBS CSI Driver Addon
resource "aws_eks_addon" "ebs_csi_driver" {
  cluster_name    = aws_eks_cluster.eks.name
  addon_name      = "aws-ebs-csi-driver"

  depends_on = [aws_eks_node_group.public-nodes,
                aws_eks_node_group.private-nodes
  ]
}

# Amazon EFS CSI Driver Addon
resource "aws_eks_addon" "efs_csi_driver" {
  cluster_name    = aws_eks_cluster.eks.name
  addon_name      = "aws-efs-csi-driver"

  depends_on = [aws_eks_node_group.public-nodes,
                aws_eks_node_group.private-nodes
  ]
}

resource "null_resource" "update_kubeconfig" {
  provisioner "local-exec" {
    command = "aws eks update-kubeconfig --region ${var.aws_region} --name ${var.cluster_name}"
  }

  depends_on = [aws_eks_cluster.eks]
}

output "region" {
  description = "AWS region"
  value       = var.aws_region
}

output "cluster_name" {
  description = "Kubernetes Cluster Name"
  value       = var.cluster_name
}