# Load Balancer
output "loadbalancerdns" {
  description = "alb dns name"
  value       = aws_lb.myalb.dns_name
}

