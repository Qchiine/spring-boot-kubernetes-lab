<#
    Deploie demo-k8s sur Minikube (etapes 1 a 7 du TP 33).
    Usage : .\scripts\deploy.ps1
#>
$ErrorActionPreference = "Stop"
$racine = Split-Path $PSScriptRoot -Parent
Set-Location $racine

Write-Host "1/5 Build Maven" -ForegroundColor Cyan
mvn -B -q -DskipTests package

Write-Host "2/5 Build image dans Minikube" -ForegroundColor Cyan
minikube image build -t demo-k8s:1.0.0 .

Write-Host "3/5 Namespace + ConfigMap + Deployment + Service" -ForegroundColor Cyan
kubectl apply -f k8s/00-namespace.yaml
kubectl apply -f k8s/01-configmap.yaml
kubectl apply -f k8s/02-deployment.yaml
kubectl apply -f k8s/03-service.yaml

Write-Host "4/5 Attente du rollout" -ForegroundColor Cyan
kubectl rollout status deployment/demo-k8s-deployment -n lab-k8s --timeout=180s

Write-Host "5/5 Acces" -ForegroundColor Green
kubectl get pods -n lab-k8s
kubectl get svc -n lab-k8s
Write-Host ""
Write-Host "Test :" -ForegroundColor Yellow
Write-Host "  kubectl port-forward -n lab-k8s svc/demo-k8s-service 18080:8080"
Write-Host "  curl http://localhost:18080/api/hello"