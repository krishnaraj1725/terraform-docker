
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///Users/krishnarajc/.docker/run/docker.sock"
}

# Download the Nginx Docker image
resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = true
}

# Create Docker container
resource "docker_container" "nginx_container" {
  name  = "terraform-nginx"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8085
  }
}

# Display container information
output "container_name" {
  value = docker_container.nginx_container.name
}

output "container_id" {
  value = docker_container.nginx_container.id
}
