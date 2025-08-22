# resource "aws_iam_policy" "cloudwatch_policy1" {
#   name        = "CloudWatchAgentServerPolicy1"
#   description = "Policy for allowing CloudWatch agent to push logs and metrics"
#   policy      = jsonencode({
#     Version = "2012-10-17",
#     Statement = [
#       {
#         Effect = "Allow",
#         Action = [
#           "logs:PutLogEvents",
#           "logs:DescribeLogStreams",
#           "logs:CreateLogStream",
#           "logs:CreateLogGroup",
#           "logs:DescribeLogGroups",
#           "logs:PutRetentionPolicy"
#         ],
#         Resource = "*"
#       },
#       {
#         Effect = "Allow",
#         Action = [
#           "cloudwatch:PutMetricData"
#         ],
#         Resource = "*"
#       }
#     ]
#   })
# }

# resource "aws_iam_role" "eks_worker_node_role1" {
#   name               = "eks-worker-node-role1"
#   assume_role_policy = jsonencode({
#     Version = "2012-10-17",
#     Statement = [
#       {
#         Effect = "Allow",
#         Principal = {
#           Service = "ec2.amazonaws.com"
#         },
#         Action = "sts:AssumeRole"
#       }
#     ]
#   })
# }

# resource "aws_iam_role_policy_attachment" "attach_cloudwatch_policy1" {
#   policy_arn = aws_iam_policy.cloudwatch_policy1.arn
#   role       = aws_iam_role.eks_worker_node_role1.name
# }

# resource "aws_iam_role_policy_attachment" "attach_eks_worker_node_policy1" {
#   policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
#   role       = aws_iam_role.eks_worker_node_role1.name
# }

# resource "aws_iam_role_policy_attachment" "attach_ec2_container_registry_policy1" {
#   policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
#   role       = aws_iam_role.eks_worker_node_role1.name
# }