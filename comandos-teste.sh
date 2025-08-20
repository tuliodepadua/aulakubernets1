# Comandos para testar a aplicação no Minikube

# 1. Configurar Docker para usar o daemon do Minikube
# Para bash/zsh (Git Bash no Windows):
eval $(minikube docker-env)

# Para PowerShell:
# minikube -p minikube docker-env | Invoke-Expression

# 2. Construir a imagem localmente no Minikube
docker build -t hello-node:local .

# 3. Aplicar os manifests Kubernetes
kubectl apply -f k8s.yaml

# 4. Verificar se Pods e Service foram criados
kubectl get pods,svc -o wide

# 5. Descrever o Service para ver detalhes da configuração
kubectl describe svc hello-node-svc

# 6. Obter IP do nó Minikube
minikube ip

# 7. Testar a aplicação
curl http://$(minikube ip):30080/hello

# 8. (Opcional) Se nodePort 30080 não estiver disponível:
# Remova o campo nodePort do Service e obtenha a porta alocada automaticamente:
kubectl get svc hello-node-svc -o jsonpath='{.spec.ports[0].nodePort}'

# 9. Comandos úteis para monitoramento:
# Ver logs dos Pods:
kubectl logs -l app=hello-node

# Verificar status dos Pods:
kubectl get pods -l app=hello-node

# Testar balanceamento de carga (execute múltiplas vezes):
for i in {1..5}; do curl http://$(minikube ip):30080/hello; echo; done
