#!/usr/bin/env bash

# Exit immediately if a command exits with a non-zero status
set -e

CLUSTER_NAME="kind-cilium-cluster"
CILIUM_VERSION="1.17.0" # You can update this to the latest stable version

echo "========================================="
echo "1. Creating Kind Cluster Configuration..."
echo "========================================="

# Create a Kind config file that disables the default CNI
cat <<EOF > kind-config.yaml
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
networking:
  disableDefaultCNI: true # Crucial for Cilium to take over networking
  podSubnet: "10.244.0.0/16"
  serviceSubnet: "10.96.0.0/12"
nodes:
- role: control-plane
- role: worker
- role: worker
EOF

echo "========================================="
echo "2. Launching Kind Cluster: ${CLUSTER_NAME}..."
echo "========================================="

kind create cluster --name "${CLUSTER_NAME}" --config kind-config.yaml

echo "========================================="
echo "3. Adding Cilium Helm Repository..."
echo "========================================="

helm repo add cilium https://helm.cilium.io/
helm repo update

echo "========================================="
echo "4. Installing Cilium via Helm..."
echo "========================================="

# Install Cilium configured specifically for Kind's environment
helm install cilium cilium/cilium \
  --version "${CILIUM_VERSION}" \
  --namespace kube-system \
  --set nodeinit.enabled=true \
  --set kubeProxyReplacement=true \
  --set k8sServiceHost="${CLUSTER_NAME}-control-plane" \
  --set k8sServicePort=6443

echo "========================================="
echo "5. Waiting for Cluster and Cilium to be Ready..."
echo "========================================="

# Wait for nodes to recognize Cilium and transition out of 'NotReady'
echo "Waiting for nodes to become Ready..."
kubectl wait --for=condition=Ready nodes --all --timeout=300s

# Wait for Cilium pods to be fully deployed
echo "Waiting for Cilium daemonset to roll out..."
kubectl rollout status ds/cilium -n kube-system --timeout=300s

echo "========================================="
echo " Cleanup: Removing temporary config file"
echo "========================================="
rm kind-config.yaml

echo "========================================="
echo " Success! Your Kind + Cilium cluster is ready."
echo "========================================="
kubectl get nodes -o wide