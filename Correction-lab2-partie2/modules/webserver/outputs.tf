output "host_port" {
  description = "Port externe utilisé par le frontend Nginx"
  value       = docker_container.frontend.ports[0].external
}
