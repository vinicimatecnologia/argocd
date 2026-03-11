#!/usr/bin/env bash
# Obtém a senha inicial do admin do ArgoCD
set -euo pipefail

NAMESPACE="${1:-argocd}"

echo "Obtendo senha inicial do ArgoCD admin..."
kubectl -n "${NAMESPACE}" get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d
echo ""
echo ""
echo "Use: argocd login <HOST> --username admin --password <senha acima>"
