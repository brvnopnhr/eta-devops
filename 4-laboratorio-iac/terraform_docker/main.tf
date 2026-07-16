terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 2.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_container" "nginx" {
  name  = "nginx_server"
  image = docker_image.nginx.name

  ports {
    internal = 80
    external = 8000
  }

  volumes {
    host_path      = "${abspath("${path.module}/index.html")}"
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }
}

