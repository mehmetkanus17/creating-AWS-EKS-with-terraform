resource "null_resource" "iam_oidc_provider" {
  provisioner "local-exec" {
    command = "eksctl utils associate-iam-oidc-provider --region=${var.aws_region} --cluster=${var.cluster_name} --approve"
  }

  depends_on = [aws_eks_addon.ebs_csi_driver,
                aws_eks_addon.efs_csi_driver
  ]
}

resource "null_resource" "iamserviceaccount" {
  provisioner "local-exec" {
    command = "eksctl create iamserviceaccount --name ebs-csi-controller-sa --namespace kube-system --cluster ${var.cluster_name} --attach-policy-arn arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy --approve --role-only --role-name AmazonEKS_EBS_CSI_DriverRole"
  }

  depends_on = [null_resource.iam_oidc_provider]
}