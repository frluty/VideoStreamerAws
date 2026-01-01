# AWS Video Streaming Automation Project

   
## Project Structure

- **terraform/**: provisioning AWS resources.
  - main.tf: 
  - variables.tf: 
  - outputs.tf: 
  - terraform.tfvars
  - backend.tf # allow to save tfstate to avoid recreation of ressources

- **ansible/**: configuring the EC2 instances.
  - playbooks/setup_web_frontend.yml: Playbook for setting up NGINX on the Web Frontend.
  - playbooks/setup_video_streamer.yml: Playbook for installing FFmpeg on the Video Streamer.
  - playbooks/deploy-certificate.yml 
  - inventory: Inventory file for Ansible hosts.

- **docs/**: 
  - architecture.md
  - LLD to add

- **.github/**: 
  - workflows/ci.yml

- **.gitignore**: Specifies files and directories to be ignored by Git.

## Github Action Instructions

  - before trigger any pipelines, verify if the secrets are still valide, if not, update repo secrets on https://github.com/jl-mhub/aws-video-streaming-automation/settings/secrets/actions
    - AWS access key ID
    - AWS secret access key
    - AWS session token

    info in https://intuitivesoft.awsapps.com/start/#/?tab=accounts, copy the last part option3
   
## Search Ressource on AWS Instructions 
All ressources are created with tag team = "LMJ"
