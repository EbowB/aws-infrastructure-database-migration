# AWS Two-Tier Infrastructure & Database Migration

## Project Overview

This project demonstrates the deployment of a two-tier application infrastructure on AWS using Terraform, followed by a MySQL database migration and WordPress application integration.

The environment consists of a publicly accessible WordPress web server and a privately hosted MySQL database server deployed inside a custom AWS Virtual Private Cloud (VPC).

The objective was to build a segmented infrastructure environment, migrate an existing database into a new database server, and establish private network communication between the application and database tiers.

## Architecture

<img width="961" height="885" alt="image" src="https://github.com/user-attachments/assets/e16abd15-abc7-426a-8cb5-b5665ca12684" />


### Infrastructure Components

| Component | Purpose |
|---|---|
| AWS VPC | Provides an isolated network environment |
| Public subnets | Host the internet-facing web server |
| Private subnets | Host the database server |
| Internet Gateway | Provides internet connectivity for public resources |
| NAT Gateway | Enables outbound internet access for private resources |
| Route Tables | Control traffic routing between network segments |
| Security Groups | Restrict traffic to required ports and sources |
| EC2 – Web Server | Runs WordPress, Apache and PHP |
| EC2 – Database Server | Hosts the MySQL database |
| Terraform | Automates infrastructure provisioning |

## Technology Stack

- **Cloud Platform:** Amazon Web Services (AWS)
- **Infrastructure as Code:** Terraform
- **Operating System:** Ubuntu Linux
- **Web Server:** Apache
- **Application:** WordPress
- **Database:** MySQL
- **Application Runtime:** PHP
- **Version Control:** Git and GitHub

## Network Design
<img width="954" height="474" alt="image" src="https://github.com/user-attachments/assets/c26758a8-7bd4-4e2d-8f87-d2228421c597" />

The infrastructure uses a custom VPC with separate public and private subnets.

**Web Tier**
- Deployed in a public subnet.
- Accessible through its public IP address.
- Runs Apache, PHP and WordPress.
<img width="950" height="533" alt="image" src="https://github.com/user-attachments/assets/7d773dc8-ea2a-42ca-9dee-a0cb355cf35f" />
<img width="746" height="276" alt="image" src="https://github.com/user-attachments/assets/00c36c9d-7739-417a-be1d-112ccf77e017" />
<img width="721" height="489" alt="image" src="https://github.com/user-attachments/assets/12c885b1-8483-470b-9655-a6a2b61759b2" />

- Communicates with the database using its private IP address.
<img width="950" height="440" alt="image" src="https://github.com/user-attachments/assets/e71e6fc3-5113-44f6-9f06-7b7b723a2f29" />


**Database Tier**
- Deployed in a private subnet.
- Does not require direct public internet access for inbound database connections.
- Accepts MySQL connections on TCP port 3306 from the authorized web server.
- Hosts the migrated application database.

**Security**
- Security groups control inbound and outbound traffic.
- MySQL access is restricted to the web server's private IP address.
- Database communication occurs over the private VPC network.

## Database Migration

The project simulates a database migration into a newly provisioned MySQL server.
<img width="575" height="344" alt="image" src="https://github.com/user-attachments/assets/dfa7066c-e7df-45f0-8c12-19a500a38783" />


The migration process involved:

1. Preparing a SQL database dump containing synthetic employee and department records.
2. Transferring the SQL dump to the new database server.
3. Creating the target database.
4. Importing the SQL dump into MySQL.
5. Creating a dedicated database account for application access.
6. Granting the required database privileges.
7. Configuring network access between the web and database servers.
8. Testing connectivity from the web server to the database server.

The migrated database contains synthetic employee and department records.

**Note:** The SQL dump was transferred to the database server and imported locally. Amazon S3 was not used in this implementation.

## Application and Database Connectivity

WordPress runs on the public web server while MySQL runs on the private database server.
<img width="952" height="449" alt="image" src="https://github.com/user-attachments/assets/7455b7ff-c329-4b8f-a4ef-f90cb7bd5f5f" />


The application connects to MySQL using the database server's private IP address and the configured database credentials.

Connectivity can be validated from the web server using:

```bash
nc -vz <DATABASE_PRIVATE_IP> 3306
```
<img width="953" height="500" alt="image" src="https://github.com/user-attachments/assets/143799d2-8eb8-4ede-9242-194798152258" />

A successful connection confirms that the web server can reach the MySQL service over the private network.
<img width="956" height="514" alt="image" src="https://github.com/user-attachments/assets/02302533-6248-41f7-817d-e3050e628fe0" />


The WordPress database configuration is maintained in `wp-config.php`. Database credentials should never be committed to the Git repository.

**Application integration status:** Document the custom WordPress employee-directory plugin and its database query validation here once its implementation is complete and verified.

## Terraform Deployment

### Prerequisites

- AWS account
- AWS CLI installed and configured
- Terraform installed
- Git installed
- Appropriate AWS IAM permissions

Configure your AWS credentials locally before deploying:

```bash
aws configure
```

Verify the configured identity:

```bash
aws sts get-caller-identity
```

### Clone the Repository

```bash
git clone https://github.com/EbowB/aws-infrastructure-database-migration.git
```

Navigate into the project directory:

```bash
cd aws-infrastructure-database-migration
```

### Initialize Terraform

```bash
terraform init
```

### Validate the Configuration

```bash
terraform validate
```

### Review the Execution Plan

```bash
terraform plan
```

### Provision the Infrastructure
<img width="935" height="491" alt="image" src="https://github.com/user-attachments/assets/f85799e8-e50e-45ef-95a5-19dcecac7423" />

```bash
terraform apply
```

Review the proposed changes and confirm when prompted.

### Destroy the Infrastructure

When the environment is no longer needed:
<img width="952" height="499" alt="image" src="https://github.com/user-attachments/assets/982c8108-8502-449c-9434-9aa8267c74f4" />

```bash
terraform destroy
```

Review the resources Terraform proposes to destroy before confirming.

## Repository Structure

```text
aws-infrastructure-database-migration/
│
├── .gitignore
├── .terraform.lock.hcl
├── 00-provider.tf
├── 01-vpc.tf
├── 02-availability_zone.tf
├── 03-public_subnet.tf
├── 04-private_subnet.tf
├── 05-main_route_table.tf
├── 06-Int_GW.tf
├── 07-NAT_GW.tf
├── 08-private_route.tf
├── 09-web_security_group.tf
├── 10-db_security_group.tf
├── 11-keypair.tf
├── 12-db_server.tf
├── 13-web_server.tf
├── output.tf
└── variable.tf
```

## Security Considerations

- Database resources are placed in private subnets.
- MySQL inbound access is restricted to the authorized web server.
- AWS credentials are not hardcoded in Terraform provider configuration.
- Private SSH keys, Terraform state files and variable files are excluded from Git.
- Application database credentials should be stored securely and never committed to source control.
- Terraform state may contain sensitive information, including generated private key material. Store it securely and do not publish it.

## Project Outcomes

This project demonstrates practical experience with:

- Provisioning AWS infrastructure using Terraform.
- Designing public and private network segments.
- Configuring VPC routing, Internet Gateway and NAT Gateway.
- Deploying Linux-based web and database servers.
- Configuring security groups and private database connectivity.
- Migrating a MySQL database using SQL dump and import.
- Preparing a WordPress application environment.
- Managing infrastructure code using Git and GitHub.

## Future Improvements

Potential enhancements include:

- Automating database backup and restoration.
- Using Amazon S3 as a database dump staging location.
- Implementing automated infrastructure deployment through GitHub Actions.
- Using AWS Systems Manager instead of relying solely on SSH.
- Moving Terraform state to a secured remote backend with state locking.
- Adding automated database connectivity and application health checks.

## Author

**Ebow Biney**

Cloud Infrastructure | Linux | Terraform | AWS | Database Migration

[GitHub Repository](https://github.com/EbowB/aws-infrastructure-database-migration)
