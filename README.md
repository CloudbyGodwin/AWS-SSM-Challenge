# AWS SSM Challenge

This project creates two VPCs, each with a private EC2 instance. The instances can communicate with each other over a VPC peering connection. The instances are managed by AWS Systems Manager (SSM) and do not have public IP addresses or open SSH ports.

, verifiable proof that each requirement is met.

## Prerequisites

*   [Terraform](https://learn.hashicorp.com/tutorials/terraform/install-cli) installed
*   [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-install.html) installed and configured with your AWS credentials

## Deployment

1.  **Clone the repository:**
    ```bash
    git clone <repository-url>
    cd aws-ssm-challenge
    ```

2.  **Create a `terraform.tfvars` file:**
    Create a file named `terraform.tfvars` and add the following content. You can use the `terraform.tfvars.example` file as a template.

    ```terraform
    aws_region = "us-east-1"
    vpc1_cidr  = "10.0.0.0/16"
    vpc2_cidr  = "10.1.0.0/16"
    db_password = "YOUR_DB_PASSWORD"
    ```

3.  **Initialize Terraform:**
    ```bash
    terraform init
    ```

4.  **Apply the Terraform configuration:**
    ```bash
    terraform apply
    ```

    Enter `yes` when prompted to apply the changes.

## Verification

After the `terraform apply` is complete, you can verify that the resources were created correctly using the AWS CLI.

*   **Verify EC2 instances:**
    ```bash
    aws ec2 describe-instances --filters "Name=tag:Name,Values=ssm-chal-ec2-a" "Name=instance-state-name,Values=running"
    aws ec2 describe-instances --filters "Name=tag:Name,Values=ssm-chal-ec2-b" "Name=instance-state-name,Values=running"
    ```

*   **Verify VPC peering:**
    ```bash
    aws ec2 describe-vpc-peering-connections --filters "Name=tag:Name,Values=vpc-a-to-vpc-b"
    ```

*   **Connect to an instance using SSM:**
    1.  Get the instance ID from the Terraform output or the AWS console.
    2.  Start a session:
        ```bash
        aws ssm start-session --target <instance-id>


## Cleanup

To destroy the infrastructure, run the following command:

```bash
terraform destroy
```