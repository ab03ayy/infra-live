terraform{
    required_providers{
        docker = {
            source = "kreuzwerker/docker"
            version = "~>3.0"
        }
    }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "spacelift-nginx:latest"
}

resource "docker_container""nginx_container"{
    image = docker_image.nginx.image_id
    name = "spacelift-nginx"

    ports{
        internal = 80
        external = 8080
    }
}