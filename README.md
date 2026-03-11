# K3s Infrastructure as Code

IaC para provisionamento de clusters K3s com Ansible, ArgoCD e Kustomize.

## Arquitetura

- **3 master nodes** (HA com embedded etcd)
- **IPv6 dual-stack** habilitado
- **Traefik** como ingress controller
- **ArgoCD** para GitOps/CD
- **Kustomize** para gerenciamento de manifests

## Estrutura do Projeto

```
.
├── ansible/
│   ├── inventories/          # Inventários por ambiente
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   ├── roles/
│   │   ├── common/           # Configurações base dos nodes
│   │   ├── k3s-server/       # Setup dos master nodes
│   │   └── k3s-agent/        # Setup dos worker nodes
│   ├── playbooks/
│   │   ├── site.yml          # Playbook principal
│   │   ├── k3s-install.yml   # Instalação do K3s
│   │   └── k3s-reset.yml     # Reset do cluster
│   └── ansible.cfg
├── kubernetes/
│   ├── base/                 # Manifests base (Kustomize)
│   │   ├── argocd/
│   │   ├── traefik/
│   │   └── namespaces/
│   └── overlays/             # Customizações por ambiente
│       ├── dev/
│       ├── staging/
│       └── prod/
├── scripts/                  # Scripts auxiliares
└── Makefile                  # Atalhos de comandos
```

## Ambientes

| Ambiente | Status | Descrição |
|----------|--------|-----------|
| DEV      | Ativo  | Ambiente de desenvolvimento |
| STAGING  | Planejado | Ambiente de homologação |
| PROD     | Planejado | Ambiente de produção |

## Pré-requisitos

- Ansible >= 2.15
- Python >= 3.10
- Acesso SSH aos nodes
- Nodes com Ubuntu 22.04+ ou Debian 12+

## Quick Start

```bash
# 1. Configurar inventário DEV
vim ansible/inventories/dev/hosts.yml

# 2. Instalar dependências Ansible
make deps

# 3. Provisionar cluster DEV
make deploy-dev

# 4. Verificar cluster
make status-dev

# 5. Aplicar manifests Kubernetes
make apply-dev
```

## Comandos Disponíveis

```bash
make deps            # Instalar dependências Ansible
make lint            # Validar playbooks e YAML
make deploy-dev      # Provisionar cluster DEV
make reset-dev       # Resetar cluster DEV
make status-dev      # Status do cluster DEV
make apply-dev       # Aplicar manifests Kubernetes no DEV
make kubeconfig-dev  # Obter kubeconfig do DEV
```

## Rede

O cluster utiliza dual-stack (IPv4 + IPv6):

| Rede | CIDR |
|------|------|
| Pod IPv4 | `10.42.0.0/16` |
| Pod IPv6 | `fd00:42::/56` |
| Service IPv4 | `10.43.0.0/16` |
| Service IPv6 | `fd00:43::/112` |
