# Terraform module for deploying a virtual network

# Define variables for the virtual network
variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
  default     = "my-virtual-network"
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "resource_group_name" {
  description = "Name of the resource group to deploy the virtual network in"
  type        = string
}

variable "location" {
  description = "Azure region where the virtual network will be deployed"
  type        = string
  default     = "East US"
}

variable "subnet_configs" {
  description = "List of subnet configurations"
  type = list(object({
    name           = string
    address_prefix = string
  }))
  default = [
    {
      name           = "default-subnet"
      address_prefix = "10.0.1.0/24"
    }
  ]
}

# Create the virtual network
resource "azurerm_virtual_network" "main" {
  name                = var.vnet_name
  address_space       = var.vnet_address_space
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = {
    Environment = "Development"
    Project     = "Terraform-VNet"
  }
}

# Create subnets within the virtual network
resource "azurerm_subnet" "main" {
  for_each = {
    for subnet in var.subnet_configs : subnet.name => subnet
  }

  name                 = each.value.name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [each.value.address_prefix]
}

# Output the virtual network ID
output "vnet_id" {
  description = "ID of the created virtual network"
  value       = azurerm_virtual_network.main.id
}

# Output the virtual network name
output "vnet_name" {
  description = "Name of the created virtual network"
  value       = azurerm_virtual_network.main.name
}

# Output the subnet IDs
output "subnet_ids" {
  description = "IDs of the created subnets"
  value       = [for subnet in azurerm_subnet.main : subnet.id]
}