# Rede compartilhada entre os containers
resource "docker_network" "test_network" {
  name = "test_network"
}

# Imagem da aplicação
resource "docker_image" "app" {
  name = "app:latest"
  build {
    context = "${path.module}/src"
  }
}

# Imagem do tester
resource "docker_image" "tester" {
  name = "tester:latest"
  build {
    context = "${path.module}/test"
  }
}

# Container da aplicação
resource "docker_container" "app" {
  name  = "app"
  image = docker_image.app.image_id

  networks_advanced {
    name = docker_network.test_network.name
  }
}

# Container do tester
resource "docker_container" "tester" {
  name  = "tester"
  image = docker_image.tester.image_id
  must_run = false
  restart = "no"

  networks_advanced {
    name = docker_network.test_network.name
  }

  depends_on = [docker_container.app]
}