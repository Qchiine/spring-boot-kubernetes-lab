<#
    Etape 10 du TP : nettoyage du lab.
#>
$ErrorActionPreference = "Continue"
$racine = Split-Path $PSScriptRoot -Parent
Set-Location $racine

kubectl delete -f k8s/05-hpa.yaml --ignore-not-found
kubectl delete -f k8s/04-ingress.yaml --ignore-not-found
kubectl delete -f k8s/03-service.yaml --ignore-not-found
kubectl delete -f k8s/02-deployment.yaml --ignore-not-found
kubectl delete -f k8s/01-configmap.yaml --ignore-not-found
kubectl delete namespace lab-k8s --ignore-not-found

Write-Host "Lab nettoye. Pour arreter le cluster : minikube stop" -ForegroundColor Green