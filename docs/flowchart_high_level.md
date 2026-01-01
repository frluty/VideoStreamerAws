flowchart TD
    subgraph Terraform Job
        C1[Checkout code]
        C2[Configure AWS credentials]
        C3[Set up Terraform]
        C4[Terraform Init/Validate/Plan]
        C5[Import or create EC2 key pair]
        C6[Terraform Apply]
        C7[Upload EC2 SSH Private Key]
        C8[Attach IAM role to EC2]
    end

    subgraph Ansible Job
        D1[Checkout code]
        D2[Configure AWS credentials]
        D3[Set up Ansible]
        D4[Download EC2 SSH Key]
        D5[Set/check permissions on key]
        D6[Deploy certificate]
        D7[Setup Web Frontend]
        D8[Setup Video Streamer]
    end

    subgraph AWS Resources
        E1[EC2 Key Pair Created/Imported]
        E2[EC2 Instance Provisioned]
        E3[IAM Role Attached]
        E4[Certificate Deployed]
        E5[Web Frontend Configured]
        E6[Video Streamer Configured]
    end

    %% CI/CD job flow
    C1 --> C2 --> C3 --> C4 --> C5 --> C6 --> C7 --> C8
    D1 --> D2 --> D3 --> D4 --> D5 --> D6 --> D7 --> D8

    %% AWS interactions (blue links)
    C5 -- EC2 Key Management --> E1
    C6 -- Provision EC2 --> E2
    C8 -- Attach IAM Role --> E3
    D6 -- Deploy Cert --> E4
    D7 -- Web Frontend Config --> E5
    D8 -- Video Streamer Config --> E6

    %% Make all nodes larger font
    classDef bigText font-size:18px;
    class C1,C2,C3,C4,C5,C6,C7,C8,D1,D2,D3,D4,D5,D6,D7,D8,E1,E2,E3,E4,E5,E6 bigText;

    %% AWS nodes and links in blue
    classDef aws fill:#e6f2ff,stroke:#0073bb,stroke-width:2px;
    class E1,E2,E3,E4,E5,E6 aws;
    linkStyle 12,13,14,15,16,17,18,19 stroke:#0073bb,stroke-width:3px;

    %% Color for jobs
    classDef terraform fill:#ffe6cc,stroke:#ff9900,stroke-width:2px;
    classDef ansible fill:#e6ffe6,stroke:#33cc33,stroke-width:2px;
    class C1,C2,C3,C4,C5,C6,C7,C8 terraform;
    class D1,D2,D3,D4,D5,D6,D7,D8 ansible;