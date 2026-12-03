resource "helm_release" "ingress_nginx" {
  name       = "ingress-nginx"
  # {must_match}
  repository = "https://kubernetes.github.io/ingress-nginx"
  chart      = "ingress-nginx"
  version    = "4.12.1"
}

resource "helm_release" "f5_nginx_ingress" {
  name       = "nginx-ingress"
  # {must_not_match}
  repository = "oci://ghcr.io/nginx/charts"
  chart      = "nginx-ingress"
}

resource "kubernetes_deployment" "controller" {
  spec {
    template {
      spec {
        container {
          name  = "controller"
          # {must_match}
          image = "registry.k8s.io/ingress-nginx/controller:v1.12.1"
        }
      }
    }
  }
}

data "http" "ingress_nginx_manifest" {
  # {must_match}
  url = "https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.12.1/deploy/static/provider/cloud/deploy.yaml"
}
