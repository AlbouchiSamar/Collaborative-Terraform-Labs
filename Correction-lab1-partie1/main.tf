# Pulls the frontend image
resource "docker_image" "nginx" {
  name = var.name_of_image
}
# Pulls the backend image
resource "docker_image" "python" {
  name = "python:3.12-slim"
}
resource "docker_network" "private_network" {
  name = "my_network"
}

# Create a container
resource "docker_container" "backend" {
  image = output.id_of_image
  name  = "python-backend"
  networks_advanced {
    name = docker_network.private_network.name
  }
  upload {
    file = "/app/app.py"
    content = file("backend.py")
    executable = false
  }
  command = ["python","/app/app.py"]

}

# Create a container
resource "docker_container" "frontend" {
  image = docker_image.nginx.image_id
  name  = "nginx-frontend"
  networks_advanced {
    name = docker_network.private_network.name
  }
  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = file("default.conf")
    executable = false
  }
  ports{
    internal = 80
    external = 8089
  }
  depends_on = [ docker_container.backend ]
}
