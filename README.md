# Deploying Resources via Azure CLI

This project demonstrates deploying Azure networking resources using Azure CLI. The focus is on creating core network components from the command line and understanding how Azure Policy can impact deployments in governed environments.

## Requirements

To run the commands in this project, the following are required:

- An active Azure subscription
- Azure CLI installed
- Sufficient permissions to create:
  - Resource Groups
  - Virtual Networks
  - Network Security Groups
  - Network Security Group rules
- Access to a terminal or shell:
  - PowerShell
  - Git Bash
- Logged into Azure CLI:
  ```powershell
  az login
  ```

## Project Overview

This project demonstrates how to deploy Azure networking resources using Azure CLI in a subscription that initially enforced governance policies. During deployment, Azure Policy restrictions influenced how resources could be created, providing hands-on experience with real-world governance scenarios.

## Resources Deployed

All resources were deployed using Azure CLI only.

- Resource Group
- Virtual Network (VNet)
- Subnet
- Network Security Group (NSG)
- NSG inbound rule (Allow SSH – TCP 22)
  - The policy assignment was temporarily removed to allow rule creation
- NSG association to subnet

Virtual machines were intentionally excluded.

## Governance & Policy Context

The subscription initially enforced a governance policy with the following constraints:

**Required Tags (on supported resources)**
- Owner
- Environment
- CostCenter

**Allowed Location**
- eastus

**Allowed Resource Types**
- Microsoft.Resources/subscriptions/resourceGroups
- Microsoft.Network/virtualNetworks
- Microsoft.Network/networkSecurityGroups
- Microsoft.Storage/storageAccounts

**Observations**
- Resource Groups, VNets, and NSGs were denied when required tags were missing
- NSG rules do not support tags
- The policy assignment was removed to complete the NSG rule deployment for learning purposes

## Deployment Steps

### Login to Azure
```powershell
az login
```

### Create Resource Group
```powershell
az group create --name azclidemo-rg --location eastus
```

### Create Virtual Network and Subnet
```powershell
az network vnet create \
  --resource-group azclidemo-rg \
  --name azclidemo-vnet \
  --address-prefix 10.0.0.0/16 \
  --subnet-name azclidemo-subnet \
  --subnet-prefix 10.0.0.0/24
```

### Create Network Security Group
```powershell
az network nsg create \
  --resource-group azclidemo-rg \
  --name azclidemo-nsg
```

### Create NSG Inbound Rule (Allow SSH)
```powershell
az network nsg rule create \
  --resource-group azclidemo-rg \
  --nsg-name azclidemo-nsg \
  --name AllowSSH \
  --protocol Tcp \
  --destination-port-ranges 22 \
  --access Allow \
  --priority 1000 \
  --direction Inbound
```

## Validation

```powershell
az group show --name azclidemo-rg
az network vnet show --resource-group azclidemo-rg --name azclidemo-vnet
az network nsg rule list --resource-group azclidemo-rg --nsg-name azclidemo-nsg -o table
```

## Key Takeaways

- Azure CLI can be used to deploy networking resources without the Azure Portal
- Azure Policy can block deployments at multiple resource layers
- Network Security Groups control inbound and outbound traffic
- NSG rules allow granular control of access
- Precise CLI syntax is required for successful deployments

## Future Improvements

- Re-enable policy and deploy resources in a fully compliant manner
- Associate NSG to subnet explicitly
- Restrict SSH access to a specific source IP
- Add required resource tags
- Convert commands into a reusable script
- Rebuild the same deployment using Terraform

## Skills Demonstrated

- Azure CLI usage
- Azure networking fundamentals
- Network Security Group configuration
- Azure Policy awareness
- Troubleshooting deployment and governance issues
