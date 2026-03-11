.PHONY: help deps lint deploy-% reset-% status-% apply-% kubeconfig-%

ANSIBLE_DIR := ansible
KUBE_DIR := kubernetes
INVENTORY_BASE := $(ANSIBLE_DIR)/inventories

help: ## Mostrar ajuda
	@grep -E '^[a-zA-Z_%-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

deps: ## Instalar dependências Ansible
	pip install ansible ansible-lint
	cd $(ANSIBLE_DIR) && ansible-galaxy install -r requirements.yml --force || true

lint: ## Validar playbooks
	cd $(ANSIBLE_DIR) && ansible-lint playbooks/
	cd $(ANSIBLE_DIR) && ansible-playbook playbooks/site.yml --syntax-check -i inventories/dev/hosts.yml

deploy-%: ## Provisionar cluster (ex: make deploy-dev)
	cd $(ANSIBLE_DIR) && ansible-playbook playbooks/site.yml -i inventories/$*/hosts.yml

reset-%: ## Resetar cluster (ex: make reset-dev)
	cd $(ANSIBLE_DIR) && ansible-playbook playbooks/k3s-reset.yml -i inventories/$*/hosts.yml

status-%: ## Status do cluster (ex: make status-dev)
	cd $(ANSIBLE_DIR) && ansible-playbook playbooks/k3s-status.yml -i inventories/$*/hosts.yml

kubeconfig-%: ## Obter kubeconfig (ex: make kubeconfig-dev)
	cd $(ANSIBLE_DIR) && ansible-playbook playbooks/k3s-kubeconfig.yml -i inventories/$*/hosts.yml

apply-%: ## Aplicar manifests Kubernetes (ex: make apply-dev)
	kubectl apply -k $(KUBE_DIR)/overlays/$*/
