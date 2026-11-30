variable "image_name" {
  description = "Docker image name and tag to deploy"
  type        = string
  default     = "nginx:latest"
}

variable "container_memory" {
  description = "Memory limit in megabytes (MB) for each container (0 = unlimited)"
  type        = number
  default     = 512
}

variable "privileged" {
  description = "Run containers in privileged mode"
  type        = bool
  default     = false
}

variable "container_count" {
  description = "Number of containers to spawn"
  type        = number
  default     = 1

  validation {
    condition     = var.container_count >= 1
    error_message = "container_count must be at least 1."
  }
}

variable "container_name_prefix" {
  description = "Base prefix used to generate sequential container names"
  type        = string
  default     = "web-server"
}

variable "start_port" {
  description = "Starting external host port (incremented by 1 per container)"
  type        = number
  default     = 3000
}

variable "internal_port" {
  description = "Internal container port exposed by the image"
  type        = number
  default     = 80
}

variable "html_page" {
  description = "Page web par défaut"
  type = string
  default = <<-EOF
    <!DOCTYPE html>
    <html lang="fr">
    <head>
      <meta charset="UTF-8">
      <title>Info Conteneur</title>
      <style>
        body { font-family: sans-serif; display: grid; place-items: center; height: 100vh; margin: 0; }
        .card { padding: 2rem; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); text-align: center; }
        code { font-size: 1.5rem; color: #0066cc; }
      </style>
    </head>
    <body>
      <div class="card">
        <h1>Hostname du conteneur</h1>
        <code>__HOSTNAME__</code>
      </div>
    </body>
    </html>
  EOF
}
