output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.vpc.id
}

output "availability_zones" {
  description = "Availability zone 01"
  value       = data.aws_availability_zones.available.names[0]
}

output "main_route_id" {
  description = "route table id"
  value       = data.aws_route_table.default-route-table.id
}