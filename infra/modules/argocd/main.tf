resource "helm_release" "argocd" {
  name             = "argocd"
  namespace        = "argocd"
  create_namespace = true
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = var.version_chart
  timeout          = 600
}

# Application racine (« app of apps ») : ArgoCD lit deploy/argocd/ et crée les
# Applications qui s'y trouvent. Ajouter un composant = commiter un fichier.
resource "helm_release" "racine" {
  name       = "racine"
  namespace  = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argocd-apps"
  version    = var.version_chart_apps
  depends_on = [helm_release.argocd]

  values = [yamlencode({
    applications = {
      racine = {
        namespace = "argocd"
        project   = "default"
        source = {
          repoURL        = var.depot
          targetRevision = "main"
          path           = "deploy/argocd"
        }
        destination = {
          server    = "https://kubernetes.default.svc"
          namespace = "argocd"
        }
        syncPolicy = {
          automated = { prune = true, selfHeal = true }
        }
      }
    }
  })]
}
