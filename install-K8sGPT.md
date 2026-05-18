As per the website https://k8sgpt.ai/

K8sGPT is a tool for scanning your Kubernetes clusters, diagnosing and triaging issues in simple english. It has SRE experience codified into its analyzers and helps to pull out the most relevant information to enrich it with AI.

To install K8sGPT, you can follow these steps:

https://k8sgpt.ai/docs/getting-started/installation

installing on macOS or Linux:
1. Download the latest release of K8sGPT from the GitHub repository:

MacOS:
```bash
Homebrew (macOS)
brew tap k8sgpt-ai/k8sgpt
brew install k8sgpt
```
Linux:

APT (Debian/Ubuntu)

```bash

# Add the repository
curl -fsSL https://download.opensuse.org/repositories/home:/k8sgpt-ai:/stable/xUbuntu_22.04/Release.key | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/k8sgpt.gpg
echo "deb https://download.opensuse.org/repositories/home:/k8sgpt-ai:/stable/xUbuntu_22.04/ /" | sudo tee /etc/apt/sources.list.d/k8sgpt.list

# Install K8sGPT
sudo apt update
sudo apt install k8sgpt
```

YUM/DNF (RHEL/CentOS)
``` bash
# Add the repository
curl -fsSL https://download.opensuse.org/repositories/home:/k8sgpt-ai:/stable/RHEL_8/Release.key | sudo gpg --dearmor -o /etc/pki/rpm-gpg/RPM-GPG-KEY-k8sgpt
echo "[k8sgpt]
name=K8sGPT Repository
baseurl=https://download.opensuse.org/repositories/home:/k8sgpt-ai:/stable/RHEL_8/
enabled=1
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-k8sgpt" | sudo tee /etc/yum.repos.d/k8sgpt.repo

# Install K8sGPT
sudo dnf install k8sgpt
```
2. Verify the installation by running the following command:
```bash
k8sgpt --version
k8sgpt: 0.4.33 (Homebrew), built at: 2026-05-13T11:33:32Z
```
This should display the version of K8sGPT that you have installed.