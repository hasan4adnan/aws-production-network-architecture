# Customer Gateway (On-Prem tarafını temsil ediyor)
resource "aws_customer_gateway" "cgw" {
  bgp_asn    = 65000
  ip_address = "203.0.113.12" # On-Prem router public IP (örnek)
  type       = "ipsec.1"

  tags = {
    Name = "onprem-customer-gw"
  }
}

# VPN Connection (AWS <-> On-Prem arasında)
resource "aws_vpn_connection" "vpn" {
  customer_gateway_id = aws_customer_gateway.cgw.id
  transit_gateway_id  = aws_ec2_transit_gateway.tgw.id
  type                = "ipsec.1"

  static_routes_only = false

  tags = {
    Name = "tgw-site-to-site-vpn"
  }
}

# VPN Connection Routes (On-Prem network range örnek)
resource "aws_vpn_connection_route" "onprem_route" {
  vpn_connection_id = aws_vpn_connection.vpn.id
  destination_cidr_block = "192.168.0.0/16"
}
