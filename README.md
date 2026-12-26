# TP 33 — Déploiement d'une application Spring Boot sur Kubernetes

API `/api/hello` déployée sur un cluster Minikube (namespace `lab-k8s`),
exposée par un Service NodePort sur le port **30080**.

---

## 1. Cluster et namespace

<p align="center">
  <img src="docs/screenshots/01-namespace.png" alt="Namespaces du cluster" width="100%">
</p>

<p align="center">
  <img src="docs/screenshots/08-nodes.png" alt="Noeud Minikube pret" width="100%">
</p>

---

## 2. Deployment : 2 replicas en Running

<p align="center">
  <img src="docs/screenshots/04-deployment.png" alt="Deployment" width="100%">
</p>

<p align="center">
  <img src="docs/screenshots/02-pods.png" alt="Deux pods Running" width="100%">
</p>

<p align="center">
  <img src="docs/screenshots/06-describe-pod.png" alt="Probes liveness/readiness/startup et ressources" width="100%">
</p>

---

## 3. Service NodePort et reponse de l'API

<p align="center">
  <img src="docs/screenshots/03-service.png" alt="Service demo-k8s-service (30080)" width="100%">
</p>

<p align="center">
  <img src="docs/screenshots/10-api-reponse.png" alt="GET /api/hello via Kubernetes" width="100%">
</p>

---

## 4. ConfigMap et exploitation

<p align="center">
  <img src="docs/screenshots/05-configmap.png" alt="ConfigMap demo-k8s-config" width="100%">
</p>

<p align="center">
  <img src="docs/screenshots/07-logs.png" alt="Logs du pod" width="100%">
</p>

<p align="center">
  <img src="docs/screenshots/09-events.png" alt="Evenements du namespace" width="100%">
</p>

