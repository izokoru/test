resource "kubernetes_deployment" "web" {
  spec {
    template {
      spec {
        container {
          name = "web"
          # {must_match}
          image = "nginx:1.27.0-alpine"
        }
        container {
          name = "fixed"
          # {must_not_match}
          image = "nginx:1.30.8-alpine"
        }
        container {
          name = "moving"
          # {must_not_match}
          image = "nginx:${var.nginx_version}"
        }
      }
    }
  }
}

resource "docker_image" "nginx" {
  # {must_match}
  name = "nginxinc/nginx-unprivileged:1.30.6"
}

resource "docker_container" "nginx" {
  name = "nginx"
  # {must_match}
  image = "nginx:1.24"
}

resource "docker_image" "fixed" {
  # {must_not_match}
  name = "nginx:1.31.10"
}
