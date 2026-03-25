variable "location" {
  description = "The Azure region where resources will be created"
  default     = "francecentral"
}

variable "resource_group_name" {
  description = "The name of the resource group"
  default     = "rg-vpn-france"
}

variable "vnet_name" {
  description = "The name of the virtual network"
  default     = "vnet-vpn-france"
}

variable "vnet_address_space" {
  description = "The address space for the virtual network"
  default     = ["10.0.0.0/16"]
}

variable "gateway_subnet_prefix" {
  description = "The address prefix for the GatewaySubnet"
  default     = ["10.0.1.0/24"]
}

variable "vpn_gateway_name" {
  description = "The name of the VPN Gateway"
  default     = "vpngw-france"
}

variable "onprem_gateway_ip" {
  description = "Public IP address of the on-premises VPN device (Placeholder)"
  default     = "1.2.3.4"
}

variable "onprem_address_space" {
  description = "Address space of the on-premises network"
  default     = ["192.168.1.0/24"]
}

variable "shared_key" {
  description = "Shared key for the VPN connection"
  default     = "ReplaceWithStrongSecretKey123!"
  sensitive   = true
}
