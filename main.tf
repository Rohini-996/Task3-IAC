terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "~> 4.7.0"  
    }
  }
}

# Connects to your local Docker daemon by default
provider "docker" {}

#1. Pull the Docker Image 
resource "docker_image" "nginx_image" {
  name         = "nginx:alpine"
  keep_locally = false
}

#2. Create and start the container
resource "docker_container" "app_container" {
  name = "terraform-docker-container"
  image = docker_image.nginx_image.image_id #interpolation

  ports {
    internal = 80
    external = 8082
  }

  restart = "unless-stopped"
}

