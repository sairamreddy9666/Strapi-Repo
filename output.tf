output "strapi_url" {
  value = aws_instance.strapi_server[0].public_ip
}
