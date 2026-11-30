output "container_names" {
  description = "Names of the spawned Docker containers"
  value       = docker_container.this[*].name
}

output "endpoints" {
  description = "Local HTTP endpoints for each spawned container"
  value = [
    for idx in range(var.container_count) :
    "http://localhost:${var.start_port + idx}"
  ]
}
