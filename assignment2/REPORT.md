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


3. 

Idempotency-runs
i-0c36d1f80999f886b        : ok=5    changed=4    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0
i-0c36d1f80999f886b        : ok=4    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0


2. 
Measurements were recorded from instance launch intil the webserver returned an HTTP response
(in boot-to-ready-ansible.tx, boot-to-ready-golden.txt, 
also two further timing files for ansible and golden)

| Approach 	      | Launch start (UTC)   | First HTTP response (UTC) | Total time to ready |

| Terraform + Ansible | 2026-12-03T23:29:26Z | 2026-12-03T23:31:10Z      | 104 s 	       |
| Golden AMI (Packer) | 2026-12-03T23:29:26Z | 2026-12-03T23:29:50Z 	 | 24 s 	       |
The Launch start times are the same because I had to relaunch the learner lab. the Total time to Ready
however is the time before learner lab reset. The times are also saved in the timing txt files (they were so I could remember)



The Packer golden ami booted and served traffic in 24s seconds because packages, servie enablement, and configuration were already baked in, 
whereas the Terraform + Ansible flow takes 104s seconds due to dynamic inventory/connection setuppackage installation, template rednering and service configuration at runtime
Therefore I will recommend Packer Golden AMI as it is significantly faster
