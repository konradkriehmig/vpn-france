AI generated Content to help me setup a VPN when I need it.

# Azure VPN Gateway - France Central

This repository contains Terraform configuration to deploy a Route-Based VPN Gateway in Azure (France Central region).

## Resources Created

- **Resource Group**: `rg-vpn-france`
- **Virtual Network**: `vnet-vpn-france` (10.0.0.0/16)
- **Subnet**: `GatewaySubnet` (10.0.1.0/24)
- **Public IP**: `pip-vpn-gateway` (Standard SKU)
- **VPN Gateway**: `vpngw-france` (VpnGw1, RouteBased)
- **Local Network Gateway**: `lgw-onprem` (Placeholder for on-premises connection)
- **Connection**: `conn-s2s-onprem` (Site-to-Site IPsec)

## Usage

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Review the Plan**:
   ```bash
   terraform plan
   ```

3. **Deploy**:
   ```bash
   terraform apply
   ```

## Configuration

You can customize the deployment by creating a `terraform.tfvars` file or modifying `variables.tf`.

Key variables:
- `location`: Default is `francecentral`.
- `onprem_gateway_ip`: **Required**. The public IP of your on-premises VPN device. Update this in `variables.tf` or provide it at runtime.
- `shared_key`: **Required**. The shared secret for the IPSec connection.

## Security Note

The `shared_key` in `variables.tf` is a placeholder. **Do not commit real secrets to version control.** Use a secure variable store or pass it as a command-line argument:

```bash
terraform apply -var="shared_key=YourSuperStrongSecretKey"
```
