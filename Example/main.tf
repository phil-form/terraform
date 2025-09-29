# When you write a new Terraform configuration, we recommend defining your provider blocks and other
# primary infrastructure in main.tf as a best practice. As you add to your configuration, you may choose
# to organize related infrastructure into different files.
#
# Review the blocks in your main.tf file.
#
# Providers
# The provider block configures options that apply to all resources managed by your provider,
# such as the region to create them in. This provider block configures the aws provider.
# The label of the provider block corresponds to the name of the provider in the required_providers list in your terraform block.
provider "aws" {
  region = "eu-north-1"
}

# You can use multiple provider blocks in your Terraform configuration to configure multiple providers
# or multiple instances of the same provider with different configurations, such as a different region.
# Terraform providers must authenticate with your cloud provider's API to manage your resources.
# Providers often support multiple authentication methods.
#
# Terraform's AWS provider uses the same authentication methods as the AWS CLI.
# If you have not already done so, configure your AWS credentials as environment variables in your terminal.
#
# To use your IAM credentials to authenticate the Terraform AWS provider,
# set the AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY environment variables.
# export AWS_ACCESS_KEY_ID=
# export AWS_SECRET_ACCESS_KEY=
# https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-envvars.html

# Resources
# The resource block describes one or more infrastructure objects, such as virtual networks,
# compute instances, or higher-level components such as DNS records.
# Each resource block specifies the type and name of the resource, as well as the configuration parameters
# that define the resource.

# Data sources
# You can use data blocks to query your cloud provider for information about other resources.
# This data source fetches data about the latest AWS AMI (Amazon Machine Image) that matches the filter,
# so you do not have to hardcode the AMI ID into your configuration. Data sources help
# keep your configuration dynamic and avoid hardcoded values that can become stale.
data "aws_ami" "ubuntu" {
  # Fetch the most recent AMI that matches the filter criteria.
  most_recent = true

  # The filter block defines criteria for selecting the AMI.
  # In this example, the filter selects the latest Ubuntu 24.04 AMI.
  # The name pattern uses a wildcard (*) to match any AMI name that starts with
  # "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-".
  filter {
    name = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
  # url to find AMI IDs for different regions
  # https://cloud-images.ubuntu.com/locator/ec2/
  # List of all available filters: https://docs.aws.amazon.com/cli/latest/reference/ec2/describe-images.html#options
  # list of all AMI owners: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/AMIs.html#ami-aliases
  # List AMIs in command line
  # aws ec2 describe-images --owners 099720109477 --filters "Name=name,Values=ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"

  # The owners argument specifies the owner of the AMI.
  # The value "099720109477" is the AWS account ID for Canonical, the publisher of Ubuntu.
  # Specifying the owner helps ensure that you get an official Ubuntu AMI.
  owners = ["099720109477"] # Canonical
}

# Provider developers determine supported resources types and their arguments.
# The first line of a resource block declares a resource type and resource name.
# In this example, the resource type is aws_instance. The prefix of the resource type corresponds to the name of the provider,
# and the rest of the string is the provider-defined resource type. Together, the resource type and resource name form
# a unique resource address for the resource in your configuration. The resource address for your
# EC2 instance is aws_instance.app_server. You can refer to a resource in other parts of your configuration by its resource address.
#
resource "aws_instance" "app_server" {
# The arguments in your resource block configure the resource and its behavior:
  # The ami argument specifies which machine image to use by referencing your data.aws_ami.ubuntu data source's id attribute.
  ami           = data.aws_ami.ubuntu.id
  # The instance_type argument hardcodes t2.micro as the type, which qualifies for the AWS free tier.
  instance_type = "t2.micro"

  # The tags argument sets the EC2 instance's name. You can also set other tags for your EC2 instance in the tags argument.
  tags = {
    Name = "learn-terraform"
  }
}
