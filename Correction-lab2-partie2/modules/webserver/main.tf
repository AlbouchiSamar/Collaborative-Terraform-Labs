# Pull the frontend image
resource "docker_image" "nginx" {
  name = var.nginx_image
}

# Pull the backend image
resource "docker_image" "python" {
  name = var.python_image
}

# Create Docker network
resource "docker_network" "private_network" {
  name = var.network_name
}

# Create backend container
resource "docker_container" "backend" {
  image = docker_image.python.image_id
  name  = "python-backend"

  networks_advanced {
    name = docker_network.private_network.name
  }

  upload {
    file       = "/app/app.py"
    content    = file("${path.root}/backend.py")
    executable = false
  }

  command = ["python", "/app/app.py"]
}

# Create frontend container
resource "docker_container" "frontend" {
  image = docker_image.nginx.image_id
  name  = "nginx-frontend"

  networks_advanced {
    name = docker_network.private_network.name
  }

  upload {
    file       = "/etc/nginx/conf.d/default.conf"
    content    = file("${path.root}/default.conf")
    executable = false
  }

  ports {
    internal = 80
    external = var.host_port
  }

  depends_on = [docker_container.backend]
}
