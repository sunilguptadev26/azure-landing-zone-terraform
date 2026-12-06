# Azure Landing Zone — Modular Terraform IaC

[![Terraform](https://img.shields.io/badge/Terraform-1.5%2B-7B42BC?style=for-the-badge&logo=terraform)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Microsoft_Azure-Landing_Zone-0078D4?style=for-the-badge&logo=microsoftazure)](https://azure.microsoft.com/)
[![Zero Trust](https://img.shields.io/badge/Security-Zero_Trust-00C853?style=for-the-badge&logo=azuredevops)](https://learn.microsoft.com/azure/security/)

Enterprise-grade **Azure Landing Zone (ALZ)** Infrastructure as Code built with modular Terraform (`modules/` + `environments/nonprod|prod`), implementing **Hub-and-Spoke Networking**, **Multi-Region 3-Tier Architecture (India & USA)**, **Zero Trust Security**, and **Azure Policy Governance**.

## Architecture Diagram

```mermaid
flowchart TB
    Users["Users"] --> FrontDoor["Azure Front Door"]
    FrontDoor --> AppGW_IN["India: App Gateway + WAF"]
    FrontDoor --> AppGW_US["USA: App Gateway + WAF"]
    AppGW_IN --> FW_IN["Azure Firewall + VPN Gateway"]
    AppGW_US --> FW_US["Azure Firewall + VPN Gateway"]
    FW_IN --> FE_IN["Frontend Subnet (NSG)"]
    FE_IN --> ILB_IN["Internal Load Balancer"]
    ILB_IN --> BE_IN["Backend Subnet (NSG)"]
    BE_IN --> DB_IN["Database Subnet (NSG)"]
    Bastion["Bastion Subnet"] --> FE_IN
    KV["Azure Key Vault & Storage"] --> BE_IN
    Policy["Azure Policy & Governance"] --> FW_IN
    Policy --> FW_US
```

## Repository Structure

```text
azure-landing-zone-terraform/
├── modules/
│   ├── azurerm_resource_group/
│   ├── azurerm_virtual_network/
│   ├── azurerm_subnet/
│   └── azurerm_virtual_machine/
├── environments/
│   ├── nonprod/
│   │   ├── main.tf
│   │   ├── provider.tf
│   │   ├── variables.tf
│   │   └── terraform.tfvars.example
│   └── prod/
│       ├── main.tf
│       ├── provider.tf
│       ├── variables.tf
│       └── terraform.tfvars.example
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```bash
cd environments/nonprod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```
