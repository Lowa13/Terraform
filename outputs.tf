output "container_names" {
  description = "Liste des noms des conteneurs créés"
  value       = docker_container.app[*].name
}

output "container_urls" {
  description = "URLs pour accéder aux conteneurs"
  value       = [for i in range(var.container_count) : "http://localhost:${var.starting_port + i}"]
}