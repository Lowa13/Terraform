resource "docker_image" "app" {
  name         = var.image_name
  keep_locally = false
}

resource "docker_container" "app" {
  count = var.container_count

  image      = docker_image.app.image_id
  name       = "${var.container_name_prefix}-${count.index + 1}"
  memory     = var.container_memory
  privileged = var.privileged

  ports {
    internal = var.internal_port
    external = var.starting_port + count.index
  }
}