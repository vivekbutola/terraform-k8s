resource "aws_ecr_repository" "frontend" {
  name                 = "tshirt-shop-frontend"
  image_tag_mutability = "IMMUTABLE"   # a given tag can never be overwritten - forces unique tags, safer than Docker Hub's "latest" convention

  image_scanning_configuration {
    scan_on_push = true   # basic vulnerability scanning, free with ECR
  }
}

resource "aws_ecr_repository" "api" {
  name                 = "tshirt-shop-api"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }
}

resource "aws_ecr_repository" "admin" {
  name                 = "tshirt-shop-admin"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }
}

# Lifecycle policy: auto-expire untagged images after 7 days, keep the
# registry from growing unbounded with orphaned layers from failed builds
resource "aws_ecr_lifecycle_policy" "cleanup" {
  for_each   = toset(["tshirt-shop-frontend", "tshirt-shop-api", "tshirt-shop-admin"])
  repository = each.value

  policy = jsonencode({
    rules = [{
      rulePriority = 1
      description  = "Expire untagged images older than 7 days"
      selection = {
        tagStatus   = "untagged"
        countType   = "sinceImagePushed"
        countUnit   = "days"
        countNumber = 7
      }
      action = { type = "expire" }
    }]
  })

  depends_on = [aws_ecr_repository.frontend, aws_ecr_repository.api, aws_ecr_repository.admin]
}
