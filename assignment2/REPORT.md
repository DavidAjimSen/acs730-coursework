Assignment 2

1. Github Actions
I chose Option A. This is because I do not have to open the inbound port 22 with 0.0.0.0/0 instead
connecting via AWS SSM, making it more secure. Also reusing the workflow session-scoped 
AWS credentials. And I use stage files from an s3 bucket I created in lab3,
 rather than having to manage secrets from GitHub


Pipeline
After choosing terraform apply provisions the tagged instance. 
The workflow runs dynamic inventory discovery with amazon.aws.aws_ec2 and applies the ansible-galaxy
structured role (tasks, defaults, and templates)


2. 
Measurements were recorded from instance launch intil the webserver returned an HTTP response
(in boot-to-ready-ansible.tx, boot-to-ready-golden.txt, 
also two further timing files for ansible and golden)

	  Approach | Launch Start | First HTTP Response | Total Time to Ready |


Terraform 

Packer    

The Packer golden ami booted and served traffic in _ seconds because packages, servie enablement, and configuration were already baked in, 
whereas the Terraform + Ansible flow takes _ seconds due to dynamic inventory/connection setuppackage installation, template rednering and service configuration at runtime
