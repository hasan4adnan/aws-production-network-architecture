# VPC Output
output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

# Subnets Outputs
output "public_subnets" {
  description = "IDs of the public subnets"
  value = [
    aws_subnet.public_az1.id,
    aws_subnet.public_az2.id
  ]
}

output "private_subnets" {
  description = "IDs of the private subnets"
  value = [
    aws_subnet.private_az1_1.id,
    aws_subnet.private_az1_2.id,
    aws_subnet.private_az2_1.id,
    aws_subnet.private_az2_2.id
  ]
}

# Internet Gateway Output
output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.igw.id
}

# Route Tables Outputs
output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public.id
}

output "private_route_table_ids" {
  description = "IDs of the private route tables"
  value = [
    aws_route_table.private_az1.id,
    aws_route_table.private_az2.id
  ]
}

# EC2 / Auto Scaling Outputs
output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.asg.name
}

output "launch_template_id" {
  description = "ID of the EC2 launch template"
  value       = aws_launch_template.ec2_lt.id
}

# Application Load Balancer Outputs
output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.app_alb.dns_name
}

output "alb_target_group_arn" {
  description = "ARN of the ALB target group"
  value       = aws_lb_target_group.app_tg.arn
}

# NAT Gateways
output "nat_gateway_ids" {
  description = "IDs of the NAT Gateways"
  value = [
    aws_nat_gateway.nat_az1.id,
    aws_nat_gateway.nat_az2.id
  ]
}

# NAT Elastic IPs
output "nat_eip_ids" {
  description = "Elastic IP allocation IDs for NAT Gateways"
  value = [
    aws_eip.nat_eip_az1.id,
    aws_eip.nat_eip_az2.id
  ]
}

# RDS Outputs
output "rds_endpoint" {
  description = "RDS endpoint to connect to the database"
  value       = aws_db_instance.rds.endpoint
}

output "rds_instance_id" {
  description = "ID of the RDS instance"
  value       = aws_db_instance.rds.id
}

# CloudFront Output
output "cloudfront_domain_name" {
  description = "CloudFront Distribution Domain Name"
  value       = aws_cloudfront_distribution.cf_dist.domain_name
}

# Route 53 Outputs
output "route53_zone_id" {
  description = "Route 53 Hosted Zone ID"
  value       = aws_route53_zone.primary.id
}

output "app_domain_name" {
  description = "Application domain name"
  value       = aws_route53_record.app_record.fqdn
}

# Transit Gateway Outputs
output "transit_gateway_id" {
  description = "Transit Gateway ID"
  value       = aws_ec2_transit_gateway.tgw.id
}

output "transit_gateway_arn" {
  description = "Transit Gateway ARN"
  value       = aws_ec2_transit_gateway.tgw.arn
}

# Direct Connect Outputs
output "direct_connect_gateway_id" {
  description = "Direct Connect Gateway ID"
  value       = aws_dx_gateway.dx_gw.id
}

output "direct_connect_vif_id" {
  description = "Direct Connect Virtual Interface ID"
  value       = aws_dx_private_virtual_interface.dx_vif.id
}

# VPN Outputs
output "customer_gateway_id" {
  description = "Customer Gateway ID"
  value       = aws_customer_gateway.cgw.id
}

output "vpn_connection_id" {
  description = "VPN Connection ID"
  value       = aws_vpn_connection.vpn.id
}

