output "cluster_name" {
  value = module.eks.cluster_name
}

output "configure_kubectl" {
  value = "aws eks update-kubeconfig --region ${var.aws_region} --name ${module.eks.cluster_name}"
}

output "ecr_repositories" {
  value = {
    frontend = aws_ecr_repository.frontend.repository_url
    api      = aws_ecr_repository.api.repository_url
    admin    = aws_ecr_repository.admin.repository_url
  }
}
