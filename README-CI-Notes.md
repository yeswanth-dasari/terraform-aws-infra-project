Notes for integrating Terraform infra with CI/CD:
- Use an IAM user or role with limited permissions
- Store AWS credentials in CI secrets
- Use remote state (S3 + DynamoDB) for team collaboration
- Run `terraform fmt` and `terraform validate` in your pipeline
