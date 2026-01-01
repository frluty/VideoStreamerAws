# Architecture of the AWS Video Streaming App Automation Project

## Overview
![alt text](flowchar_high_level.png)

Conception initiale avec Nat gateway en jaune, la solution est remplacée par Nat Instance via web_frontend.
![alt text](flowchart_lld_aws_focus.png)

online colaborative session 
https://www.mermaidchart.com/app/projects/5895d432-7c05-48e2-9735-faec5f63ef34/diagrams/d89ad1e3-0322-4fb3-aa50-64193004658a/share/invite/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJkb2N1bWVudElEIjoiZDg5YWQxZTMtMDMyMi00ZmIzLWFhNTAtNjQxOTMwMDQ2NThhIiwiYWNjZXNzIjoiRWRpdCIsImlhdCI6MTc1MTI4OTQzMX0.ksjrSoZKEdEyG8-j-FPaQpzBJCVswhs8oQAesTgOehw


## Architecture Diagram
![alt text](image.png)
to add

## Components
1. **Virtual Private Cloud (VPC)**: 
   - A dedicated network environment for the application, ensuring security and isolation.

2. **Subnets**: 
   - Public and private subnets are created within the VPC to host the EC2 instances and manage traffic.

3. **Internet Gateway**: 
   - Allows communication between the instances in the VPC and the internet, enabling access to the Web Frontend.

4. **EC2 Instances**:
   - **Video Streamer**: 
     - Runs the FFmpeg application to stream video content. This instance is not directly accessible from the internet.
   - **Web Frontend**: 
     - Hosts the NGINX application to serve video content to end users over HTTPS. This instance is accessible via port 443.