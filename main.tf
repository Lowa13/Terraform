resource "docker_image" "this" {
  name = var.image_name
}

resource "docker_container" "this" {
  count = var.container_count

  image      = docker_image.this.image_id
  name       = "${var.container_name_prefix}-${count.index + 1}"
  memory     = var.container_memory
  privileged = var.privileged

  ports {
    internal = var.internal_port
    external = var.start_port + count.index
  }

  upload {
    file    = "/usr/share/nginx/html/index.html"
    content = replace(var.html_page, "__HOSTNAME__", "${var.container_name_prefix}-${count.index + 1}")
  }
}
