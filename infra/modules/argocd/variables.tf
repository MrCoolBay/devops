variable "version_chart" {
  type        = string
  description = "The version of argo chart"
  default     = "10.10.3"
}

variable "version_chart_apps" {
  type        = string
  description = "Version du chart argocd-apps (application racine)"
  default     = "2.0.6"
}

variable "depot" {
  type        = string
  description = "URL https du dépôt git surveillé par ArgoCD"

  validation {
    condition     = startswith(var.depot, "https://")
    error_message = "L'URL du dépôt doit être en https:// (ArgoCD lit un dépôt public sans clé SSH)."
  }
}
