flowchart TD
    subgraph Workflow Triggers
        A1(Push to main)
        A2(Pull Request to main)
        A3(Manual Dispatch)
    end

    subgraph Trivy Job
        B1[Checkout code]
        B2[Install Trivy]
        B3[Run Trivy FS scan]
    end

    subgraph Terraform Job
        C1[Checkout code]
        C2[Configure AWS credentials]
        C3[Set up Terraform]
        C4[Terraform Init/Validate/Plan]
        C5[Import or create EC2 key pair]
        C6[Terraform Apply]
        C7[Generate & Upload Terraform Graph]
        C8[Upload EC2 SSH Private Key]
        C9[Attach IAM role to EC2]
        C10[Terraform Destroy-optional on manual]
    end

    subgraph Ansible Job
        D1[Checkout code]
        D2[Configure AWS credentials]
        D3[Set up Ansible]
        D4[List IAM policies]
        D5[Show policy content]
        D6[Install Ansible collection]
        D7[Download EC2 SSH Key]
        D8[Set/check permissions on key]
        D9[Deploy certificate]
        D10[Setup Web Frontend]
        D11[Setup Video Streamer]
    end

    subgraph AWS Resources
        E1[EC2 Key Pair Created/Imported]
        E2[EC2 Instance Provisioned]
        E3[IAM Role Attached]
        E4[Infrastructure Updated]
        E5[Certificate Deployed]
        E6[Web Frontend Configured]
        E7[Video Streamer Configured]
        E8[Resources Destroyed]
    end

    %% Workflow triggers
    A1 --> B1
    A2 --> B1
    A3 --> B1

    %% CI/CD job flow
    B3 --> C1
    C8 --> D7
    C10 -.-> D1

    C1 --> C2 --> C3 --> C4 --> C5 --> C6 --> C7 --> C8 --> C9 --> C10
    D1 --> D2 --> D3 --> D4 --> D5 --> D6 --> D7 --> D8 --> D9 --> D10 --> D11

    %% AWS side effects (blue links)
    C5 -- EC2 Key Management --> E1
    C6 -- Provision EC2 --> E2
    C9 -- Attach IAM Role --> E3
    C6 -- Infra Update --> E4
    D9 -- Deploy Cert --> E5
    D10 -- Web Frontend Config --> E6
    D11 -- Video Streamer Config --> E7
    C10 -- Destroy Resources --> E8

    %% Make all nodes larger font
    classDef bigText font-size:18px;
    class A1,A2,A3,B1,B2,B3,C1,C2,C3,C4,C5,C6,C7,C8,C9,C10,D1,D2,D3,D4,D5,D6,D7,D8,D9,D10,D11,E1,E2,E3,E4,E5,E6,E7,E8 bigText;

    %% AWS nodes and links in blue
    classDef aws fill:#e6f2ff,stroke:#0073bb,stroke-width:2px;
    class E1,E2,E3,E4,E5,E6,E7,E8 aws;
    linkStyle 30,32,31,29,28,27,26,25 stroke:#0073bb,stroke-width:3px;

    %% Color for jobs
    classDef trivy fill:#f9f,stroke:#c0c,stroke-width:2px;
    classDef terraform fill:#ffe6cc,stroke:#ff9900,stroke-width:2px;
    classDef ansible fill:#e6ffe6,stroke:#33cc33,stroke-width:2px;
    class B1,B2,B3 trivy;
    class C1,C2,C3,C4,C5,C6,C7,C8,C9,C10 terraform;
    class D1,D2,D3,D4,D5,D6,D7,D8,D9,D10,D11 ansible;

    %% Color for triggers
    classDef triggers fill:#fffbe6,stroke:#e6b800,stroke-width:2px;
    class A1,A2,A3 triggers;