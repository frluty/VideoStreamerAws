flowchart TD
    %% AWS Resources detailed
    VPC[VPC<br/>main_vpc]
    IGW[Internet Gateway]
    PUB[Public Subnet<br/>public_subnet]
    PRIV[Private Subnet<br/>private_subnet]
    PUB_RT[Route Table<br/>public_route_table]
    PRIV_RT[Route Table<br/>private_route_table]
    NAT[NAT Gateway]
    SG1[Security Group<br/>web_frontend_sg]
    SG2[Security Group<br/>video_streamer_sg]
    EC2[EC2 Instance<br/>Web Frontend]
    STREAM[EC2 Instance<br/>video_streamer]
    KEY[EC2 Key Pair<br/>LMJ_key]
    IAM[IAM Role<br/>r53-devops]
    CERT[Certificate]

    %% Terraform creates and configures AWS resources
    T[Terraform]
    T -- creates --> VPC
    T -- creates --> IGW
    T -- creates --> PUB
    T -- creates --> PRIV
    T -- creates --> PUB_RT
    T -- creates --> PRIV_RT
    T -- creates --> NAT
    T -- creates --> SG1
    T -- creates --> SG2
    T -- creates/imports --> KEY
    T -- provisions --> EC2
    T -- provisions --> STREAM
    T -- attaches --> IAM

    %% AWS resource relationships
    IGW -- attached to --> VPC
    PUB -- in --> VPC
    PRIV -- in --> VPC
    PUB_RT -- associated with --> PUB
    PRIV_RT -- associated with --> PRIV
    PUB_RT -- route to IGW --> IGW
    PRIV_RT -- route to NAT --> NAT
    NAT -- in --> PUB
    SG1 -- attached to --> EC2
    SG2 -- attached to --> STREAM
    EC2 -- in --> PUB
    STREAM -- in --> PRIV

    %% Ansible configures on top of AWS
    A[Ansible]
    A -- uses SSH Key --> KEY
    A -- configures --> EC2
    A -- configures --> STREAM
    A -- deploys --> CERT
    A -- opens ports --> SG1

    %% Styling
    classDef aws fill:#e6f2ff,stroke:#0073bb,stroke-width:2px,font-size:18px;
    classDef nat fill:#fff2cc,stroke:#e6b800,stroke-width:2px,font-size:18px;
    classDef terraform fill:#ffe6cc,stroke:#ff9900,stroke-width:2px,font-size:18px;
    classDef ansible fill:#e6ffe6,stroke:#33cc33,stroke-width:2px,font-size:18px;
    class VPC,IGW,PUB,PRIV,PUB_RT,SG1,SG2,EC2,STREAM,KEY,IAM,CERT aws;
    class NAT,PRIV_RT, nat;
    class T terraform;
    class A ansible;

    %% Colored arrows for Terraform (orange) and Ansible (green)
    linkStyle 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23 stroke:#ff9900,stroke-width:2px,stroke-dasharray: 5 3;
    linkStyle 24,25,26,27,28,29 stroke:#33cc33,stroke-width:2px;