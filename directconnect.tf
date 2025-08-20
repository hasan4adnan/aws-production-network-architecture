# Direct Connect Gateway
resource "aws_dx_gateway" "dx_gw" {
  name            = "project-dx-gateway"
  amazon_side_asn = 64512

}

# Association with Transit Gateway
resource "aws_dx_gateway_association" "dx_tgw_assoc" {
  dx_gateway_id         = aws_dx_gateway.dx_gw.id
  associated_gateway_id = aws_ec2_transit_gateway.tgw.id

  allowed_prefixes = [
    "10.0.0.0/16", # Main VPC
    "10.1.0.0/16", # Secondary VPC1
    "10.2.0.0/16"  # Secondary VPC2
  ]
}

# Example: Private Virtual Interface (for On-Premises connection)
# Note: When deploying, you need to obtain details such as bgp_asn, vlan, and peer IPs from the provider.
resource "aws_dx_private_virtual_interface" "dx_vif" {
  name             = "dx-private-vif"
  connection_id    = "dxcon-abc123" # Replace with actual Direct Connect connection ID
  dx_gateway_id    = aws_dx_gateway.dx_gw.id
  vlan             = 101
  address_family   = "ipv4"
  bgp_asn          = 65010
  amazon_address   = "169.254.100.1/30"
  customer_address = "169.254.100.2/30"

  tags = {
    Name = "dx-private-vif"
  }
}
