# The terraform {} block configures Terraform itself, including which providers to install,
# and which version of Terraform to use to provision your infrastructure.
# Using a consistent file structure makes maintaining your Terraform projects easier,
# so we recommend configuring your Terraform block in a dedicated terraform.tf file.
#
# Create and open a new file named terraform.tf with the following configuration to define your Terraform block.

terraform {
  # Terraform uses binary plugins called providers to manage your resources by calling your cloud provider's APIs.
  # Terraform providers are distributed and versioned separately from Terraform.
  # By decoupling providers from the Terraform binary, Terraform can support any infrastructure vendor with an API.
  # The required_providers block lets you set version constraints on the providers your configuration uses.
  # HashiCorp maintains the Terraform Registry, from which you can source public Terraform providers and modules.
  required_providers {
    # Set source and version arguments for each provider in the required_providers block.
    aws = {
      # The source argument specifies a hostname (optional), namespace, and provider name. In the example configuration,
      # the aws provider's source is hashicorp/aws, which is a shortened form of registry.terraform.io/hashicorp/aws,
      # the address of the provider in the Terraform Registry.
      source  = "hashicorp/aws"
      # The version argument sets a version constraint for your AWS provider. If you do not specify a version constraint,
      # Terraform defaults to the most recent version of the provider.
      # We recommend using version constraints to ensure that Terraform does not install a version of the provider
      # that you have not tested with your configuration. The string ~> 5.92 means your configuration supports
      # any version of the provider with a major version of 5 and a minor version greater than or equal to 92.
      version = "~> 5.92"
    }
  }

  # The example configuration also defines the required version of Terraform, itself. The string >= 1.2 means
  # your configuration supports any version of Terraform greater than or equal to 1.2.
  # When you installed Terraform, you probably installed the latest version currently available.

  # to get the current version : terraform -version
  required_version = ">= 1.2"
}