# K8sAgent AI Integration

A comprehensive learning resource for identifying and resolving Kubernetes cluster issues using K8sAgent integrated with AI models (Ollama, OpenAI, and Anthropic Claude).

## 📚 Overview

This repository contains guides and configurations for:
- Setting up KinD (Kubernetes in Docker) clusters
- Installing and configuring K8sGPT/K8sAgent
- Integrating Ollama for local LLM capabilities
- Connecting to OpenAI and Anthropic Claude APIs
- Using Claude Desktop with K8sAgent
- Real-world use cases for issue detection and resolution

## 🎯 Key Features

✅ **Local AI Integration** - Run Ollama locally without external API dependencies  
✅ **Multiple LLM Support** - OpenAI, Anthropic Claude, and local models  
✅ **Easy KinD Setup** - Automated scripts for Kubernetes cluster creation  
✅ **K8sAgent Integration** - Automatic issue identification in Kubernetes  
✅ **Production Ready** - Real-world use cases and best practices  

## 📋 Quick Start

### 1. **Setup KinD Cluster with Cilium**
```bash
bash setup-kind-cilium.sh
```
See: [setup-kind-cilium.sh](setup-kind-cilium.sh)

### 2. **Install K8sGPT/K8sAgent**
Follow the guide: [install-K8sGPT.md](install-K8sGPT.md)

### 3. **Configure Your AI Backend**

#### Option A: Local Ollama
- Guide: [ollama.md](ollama.md)
- K8sGPT Setup: [Configuring_K8sGPT_with_ollama.md](Configuring_K8sGPT_with_ollama.md)

#### Option B: OpenAI
```bash
k8sgpt auth add --provider openai
```

#### Option C: Anthropic Claude
- Desktop Configuration: [Configure Claude Desktop.md](Configure%20Claude%20Desktop.md)

### 4. **Run K8sAgent**
```bash
k8sgpt analyze
```

## 📁 Repository Structure

```
.
├── README.md                              # This file
├── setup-kind-cilium.sh                   # KinD cluster setup script
├── install-K8sGPT.md                      # K8sGPT installation guide
├── ollama.md                              # Ollama setup and usage guide
├── Configuring_K8sGPT_with_ollama.md      # K8sGPT + Ollama integration
├── Configure Claude Desktop.md             # Claude Desktop integration
├── k8sgpt.yaml                            # K8sGPT Kubernetes configuration
├── nginx-deployment.yaml                  # Sample nginx deployment
├── use_cases.md                           # Real-world use cases
└── .gitignore                             # Git ignore rules
```

## 🚀 Getting Started

### Prerequisites
- Docker installed
- kubectl installed
- 4GB+ RAM available
- Internet connection (for initial setup)

### Step-by-Step Setup

1. **Clone this repository**
   ```bash
   git clone https://github.com/BabaFakruddin40/k8sagent-ai-integration.git
   cd k8sagent-ai-integration
   ```

2. **Create a KinD cluster**
   ```bash
   bash setup-kind-cilium.sh
   ```

3. **Install K8sGPT**
   - Follow: [install-K8sGPT.md](install-K8sGPT.md)

4. **Choose your AI backend** and configure:
   - **Local (Recommended for learning)**: [ollama.md](ollama.md)
   - **Cloud-based**: [Configure Claude Desktop.md](Configure%20Claude%20Desktop.md)

5. **Analyze your cluster**
   ```bash
   k8sgpt analyze
   ```

## 📖 Documentation

| Document | Purpose |
|----------|---------|
| [install-K8sGPT.md](install-K8sGPT.md) | Complete K8sGPT installation guide |
| [ollama.md](ollama.md) | What is Ollama and how to use it |
| [Configuring_K8sGPT_with_ollama.md](Configuring_K8sGPT_with_ollama.md) | Integrate K8sGPT with Ollama |
| [Configure Claude Desktop.md](Configure%20Claude%20Desktop.md) | Setup Anthropic Claude with K8sAgent |
| [use_cases.md](use_cases.md) | Real-world scenarios and examples |

## 🤖 AI Provider Comparison

| Feature | Ollama | OpenAI | Claude |
|---------|--------|--------|--------|
| Cost | Free | Paid | Paid |
| Internet Required | No | Yes | Yes |
| Privacy | Local | Cloud | Cloud |
| Setup Complexity | Medium | Easy | Easy |
| Model Quality | Good | Excellent | Excellent |

## 💡 Use Cases

See [use_cases.md](use_cases.md) for:
- Identifying pod crash issues
- Detecting resource constraints
- Network connectivity problems
- Configuration errors
- Security vulnerabilities

## 🛠️ Configuration Files

### K8sGPT Configuration
```yaml
# k8sgpt.yaml
# See k8sgpt.yaml for default configuration
```

### Sample Deployment
```yaml
# nginx-deployment.yaml
# Example deployment to test K8sAgent analysis
```

## 🔧 Commands

```bash
# Authenticate with AI provider
k8sgpt auth add --provider [openai|claude|ollama]

# Analyze cluster issues
k8sgpt analyze

# Get help
k8sgpt --help

# List supported analyzers
k8sgpt analyze --list-analyzers
```

## 📝 Learning Objectives

- ✅ Understand Kubernetes cluster troubleshooting
- ✅ Learn how K8sAgent identifies issues automatically
- ✅ Integrate local and cloud-based AI models
- ✅ Use AI for Kubernetes diagnostics
- ✅ Apply best practices for cluster management

## 🤝 Contributing

Feel free to fork this repository and contribute improvements:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## ❓ Troubleshooting

### K8sAgent not finding issues?
- Ensure cluster has actual issues (see nginx-deployment.yaml)
- Verify AI backend is configured correctly
- Check K8sAgent logs: `k8sgpt --debug analyze`

### Ollama connection issues?
- Verify Ollama is running: `ollama list`
- Check endpoint URL in K8sGPT config
- See [ollama.md](ollama.md) for setup details

### Claude Desktop integration not working?
- Verify Claude Desktop is installed
- Check configuration file location
- See [Configure Claude Desktop.md](Configure%20Claude%20Desktop.md)

## 📚 Additional Resources

- [K8sGPT Official Documentation](https://docs.k8sgpt.ai/)
- [Ollama GitHub Repository](https://github.com/ollama/ollama)
- [KinD Documentation](https://kind.sigs.k8s.io/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)

## 📧 Support

For issues or questions:
1. Check existing documentation
2. Review [use_cases.md](use_cases.md)
3. Create an issue in this repository

## 📄 License

This project is provided as-is for learning and educational purposes.

---

**Happy Learning! 🚀 Start with [install-K8sGPT.md](install-K8sGPT.md) if you're new to this project.**
