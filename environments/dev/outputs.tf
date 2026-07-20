output "alb_url" {
  value = "http://${module.webapp.alb_dns_name}"
}

output "vpc_id" {
  value = module.vpc.vpc_id
}
