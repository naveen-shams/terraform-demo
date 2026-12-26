# Terraform on AWS: the basics

[![Validate](https://github.com/naveen-shams/terraform-demo/actions/workflows/validate.yml/badge.svg)](https://github.com/naveen-shams/terraform-demo/actions/workflows/validate.yml)

A small example of Terraform modules: one network and one server, each in its own module, wired together through outputs.

```
main.tf
├── modules/vpc    network, public subnet, internet gateway, route table
└── modules/ec2    Ubuntu server and a security group that lets nothing in
```

## Run it

You need [Terraform](https://developer.hashicorp.com/terraform/install) 1.5 or newer and an AWS account set up with `aws configure`.

```bash
terraform init
terraform plan
terraform apply
terraform destroy   # when you are done, so that it stops costing money
```

## Settings

| Variable | Default | |
|---|---|---|
| `region` | `ap-south-1` | AWS region |
| `instance_type` | `t3.micro` | Server size |
| `ami` | empty | Empty means the newest Ubuntu 24.04 |
| `project_name` | `terraform-demo` | Used in the tags |

For a complete application, see [aws-three-tier-terraform](https://github.com/naveen-shams/aws-three-tier-terraform).

## Licence

[MIT](LICENSE)
