az group create --name azclidemo-rg --location eastus 

az network vnet create --resource-group azclidemo-rg --name azclidemo-vnet --address-prefix 10.0.0.0/16 --subnet-name azclidemo-subnet --subnet-prefix 10.0.0.0/24 

az network nsg create --resource-group azclidemo-rg --name azclidemo-nsg 

az network nsg rule create --resource-group azclidemo-rg --nsg-name azclidemo-nsg --name AllowSSH --protocol Tcp --destination-port-ranges 22 --access Allow --priority 1000 --direction Inbound