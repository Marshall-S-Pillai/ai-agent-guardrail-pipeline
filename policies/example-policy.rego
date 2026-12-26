package example

# Example OPA policy (Conftest compatible)
# Deny if a Kubernetes deployment has no resource limits

deny[msg] {
  input.kind == "Deployment"
  not input.spec.template.spec.containers[_].resources.limits
  msg := "Deployment must define resource limits"
}
