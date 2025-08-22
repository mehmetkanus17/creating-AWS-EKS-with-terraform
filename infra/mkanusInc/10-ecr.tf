# resource "aws_ecr_repository" "result" {
#   name                 = "result" 
#   image_tag_mutability = "MUTABLE"

#   image_scanning_configuration {
#     scan_on_push = true
#   }
# }
# resource "aws_ecr_repository" "web" {
#   name                 = "web" 
#   image_tag_mutability = "MUTABLE"

#   image_scanning_configuration {
#     scan_on_push = true
#   }
# }