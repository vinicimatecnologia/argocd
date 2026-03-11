#!/usr/bin/env bash
# Valida se o cluster K3s está funcionando corretamente
set -euo pipefail

echo "=== Validação do Cluster K3s ==="
echo ""

echo "1. Verificando nodes..."
kubectl get nodes -o wide
echo ""

echo "2. Verificando dual-stack nos pods..."
kubectl get pods -A -o wide
echo ""

echo "3. Verificando services com IPv6..."
kubectl get svc -A
echo ""

echo "4. Verificando ArgoCD..."
kubectl -n argocd get pods
echo ""

echo "5. Verificando Traefik..."
kubectl -n traefik get pods
echo ""

echo "6. Verificando endpoints..."
kubectl get endpoints -A
echo ""

echo "=== Validação completa ==="
