output "application_url" {
  description = "URL locale de l'application web"
  value       = "http://localhost:${module.webserver.host_port}"
}
