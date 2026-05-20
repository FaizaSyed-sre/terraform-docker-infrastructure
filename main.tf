terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx_image" {
  name = "nginx:latest"
}

resource "docker_container" "nginx_container" {
  name  = "terraform-nginx-container"
  image = docker_image.nginx_image.image_id

  ports {
    internal = 80
    external = 8088
  }

  volumes {
    host_path      = "${path.cwd}/website"
    container_path = "/usr/share/nginx/html"
  }
}