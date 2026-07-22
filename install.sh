#!/bin/bash
set -e # Exit immediately if a command exits with a non-zero status
echo "installation of multiple software and packages at once"
#updating system
sudo apt update -y
sleep 7
sudo apt install curl -y
sudo apt install -y apt-transport-https ca-certificates gnupg lsb-release

#-----------------------------------------------------------
# docker installation
echo "installation of docker......" 
sudo apt-get install docker.io -y
sleep 10
sudo usermod -aG docker $USER
echo "docker is installed"
sudo systemctl enable docker
sudo systemctl start docker
sudo systemctl status docker --no-pager

#----------------------------------------------------
#gitlab-runner
echo "Installing GitLab Runner..."
curl -L --output /usr/local/bin/gitlab-runner "https://gitlab-runner-downloads.s3.amazonaws.com/latest/binaries/gitlab-runner-linux-amd64"
sudo chmod +x /usr/local/bin/gitlab-runner
sudo useradd --comment 'GitLab Runner' --create-home gitlab-runner --shell /bin/bash || true
sudo /usr/local/bin/gitlab-runner install --user=gitlab-runner --working-directory=/home/gitlab-runner
sudo /usr/local/bin/gitlab-runner start


#install k3s
echo "Installing k3s..."


echo "=============================="
echo "Installing K3s (Clean Setup)"
echo "=============================="

# ---- Variables ----
PUBLIC_IP=$(curl -s ifconfig.me || echo "127.0.0.1")

echo "[INFO] Detected IP: $PUBLIC_IP"

# ---- Install K3s ----
echo "[STEP] Installing K3s..."
curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC="server --tls-san $PUBLIC_IP" sh -

# ---- Wait for K3s ----
echo "[STEP] Waiting for K3s service..."
for i in {1..30}; do
  if systemctl is-active --quiet k3s; then
    echo "[OK] K3s is running"
    break
  fi
  echo "Waiting... ($i)"
  sleep 5
done

# ---- Verify binary ----
if ! command -v k3s >/dev/null 2>&1; then
  echo "[ERROR] K3s not installed properly"
  exit 1
fi

# ---- Setup kubeconfig ----
echo "[STEP] Setting up kubeconfig..."
mkdir -p $HOME/.kube

sudo cp /etc/rancher/k3s/k3s.yaml $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config

export KUBECONFIG=$HOME/.kube/config

grep -qxF "export KUBECONFIG=$HOME/.kube/config" ~/.bashrc || \
echo "export KUBECONFIG=$HOME/.kube/config" >> ~/.bashrc

# ---- kubectl alias ----
grep -qxF 'alias kubectl="k3s kubectl"' ~/.bashrc || \
echo 'alias kubectl="k3s kubectl"' >> ~/.bashrc

# ---- Test cluster ----
echo "[STEP] Testing cluster..."
k3s kubectl get nodes
#==============================================================================


# Install Helm
echo "Installing Helm..."
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash


#==================================================================================
# installing prometheus
echo "Installing Prometheus..."
           # Add Helm repo
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
sudo k3s kubectl create namespace monitoring || true
helm install monitoring prometheus-community/kube-prometheus-stack \
--namespace monitoring



# Verify installations
# ============================================
echo "Verifying installations..."
docker --version
gitlab-runner --version
k3s kubectl version
helm version
echo "Installation complete!"

