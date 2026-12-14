variable "nom_cluster" {
  type        = string
  description = "Nom du cluster Kind"
}

variable "version_argocd" {
  type        = string
  description = "Version de ArgoCD"
}

variable "depot" {
  type        = string
  description = "URL https du dépôt git (public) lu par ArgoCD"
}
