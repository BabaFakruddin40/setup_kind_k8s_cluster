# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial project setup and documentation
- KinD cluster setup scripts with Cilium networking
- K8sGPT/K8sAgent installation guide
- Ollama integration documentation
- OpenAI API integration guide
- Anthropic Claude Desktop integration guide
- Real-world use cases and examples
- Kubernetes deployment examples
- Community guidelines (CODE_OF_CONDUCT.md)
- Contributing guidelines (CONTRIBUTING.md)
- GitHub issue templates (bug, feature, question)
- GitHub pull request template

### Planned
- GitHub Actions CI/CD workflows
- Automated testing framework
- Multi-provider benchmarking guide
- Advanced troubleshooting scenarios
- Performance tuning guide
- Security best practices guide
- Production deployment guide

## Project Overview

**K8sAgent AI Integration** is a learning resource for identifying and resolving Kubernetes cluster issues using K8sAgent with AI model integration.

### Key Features
- ✅ Local AI with Ollama support
- ✅ Cloud AI providers (OpenAI, Claude)
- ✅ Automated KinD cluster setup
- ✅ Real-world use cases
- ✅ Comprehensive documentation

## Getting Started

### Quick Installation

```bash
# 1. Clone the repository
git clone https://github.com/BabaFakruddin40/k8sagent-ai-integration.git
cd k8sagent-ai-integration

# 2. Setup KinD cluster
bash setup-kind-cilium.sh

# 3. Install K8sGPT
bash install-K8sGPT.md

# 4. Configure AI backend (choose one)
# Option A: Ollama (local)
# See: ollama.md

# Option B: OpenAI
k8sgpt auth add --provider openai

# Option C: Claude
# See: Configure Claude Desktop.md

# 5. Analyze your cluster
k8sgpt analyze
```

### Prerequisites
- Docker
- kubectl
- 4GB+ RAM
- Internet connection

## Installation

### Supported Platforms
- ✅ Linux (Ubuntu, Debian, CentOS)
- ✅ macOS (Intel & Apple Silicon)
- ✅ Windows (with WSL2)

### Step-by-Step Guide

1. **Review Prerequisites**
   - Docker installation: [docs.docker.com](https://docs.docker.com)
   - kubectl installation: [kubernetes.io](https://kubernetes.io/docs/tasks/tools/)

2. **Clone Repository**
   ```bash
   git clone https://github.com/BabaFakruddin40/k8sagent-ai-integration.git
   ```

3. **Follow Documentation**
   - Start with: [README.md](README.md)
   - Setup KinD: [setup-kind-cilium.sh](setup-kind-cilium.sh)
   - Install K8sGPT: [install-K8sGPT.md](install-K8sGPT.md)
   - Configure AI: [ollama.md](ollama.md) or [Configure Claude Desktop.md](Configure%20Claude%20Desktop.md)

## Usage

### Basic Commands

```bash
# Authenticate with AI provider
k8sgpt auth add --provider [ollama|openai|claude]

# Run analysis
k8sgpt analyze

# Debug mode
k8sgpt --debug analyze

# List analyzers
k8sgpt analyze --list-analyzers

# View help
k8sgpt --help
```

### Configuration

See respective documentation:
- [Ollama Configuration](ollama.md)
- [K8sGPT + Ollama Setup](Configuring_K8sGPT_with_ollama.md)
- [Claude Desktop Setup](Configure%20Claude%20Desktop.md)
- [K8sGPT Configuration](k8sgpt.yaml)

## Documentation

| Document | Description |
|----------|-------------|
| [README.md](README.md) | Project overview and quick start |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to contribute |
| [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) | Community guidelines |
| [install-K8sGPT.md](install-K8sGPT.md) | K8sGPT installation guide |
| [ollama.md](ollama.md) | Ollama setup and usage |
| [Configuring_K8sGPT_with_ollama.md](Configuring_K8sGPT_with_ollama.md) | Ollama integration |
| [Configure Claude Desktop.md](Configure%20Claude%20Desktop.md) | Claude integration |
| [use_cases.md](use_cases.md) | Real-world examples |

## Examples

### Use Case 1: Pod Crash Investigation
```bash
# Deploy sample nginx with issues
kubectl apply -f nginx-deployment.yaml

# Run analysis
k8sgpt analyze

# View recommendations
```

See [use_cases.md](use_cases.md) for more examples.

## Troubleshooting

### Common Issues

#### K8sGPT won't connect to Ollama
```bash
# Check Ollama is running
ollama list

# Verify endpoint
# Default: http://localhost:11434
# Check k8sgpt.yaml for configuration
```

#### Cluster creation fails
```bash
# Check Docker is running
docker ps

# Verify disk space
df -h

# Try again with verbose output
bash setup-kind-cilium.sh
```

#### Permission denied errors
```bash
# Check permissions
sudo chmod +x setup-kind-cilium.sh

# Run with sudo if needed
sudo bash setup-kind-cilium.sh
```

See full troubleshooting in [README.md](README.md#troubleshooting).

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for:
- How to contribute
- Commit message guidelines
- Documentation standards
- Code review process
- Community guidelines

## Related Projects

- [K8sGPT](https://github.com/k8sgpt-ai/k8sgpt) - K8sAgent project
- [Ollama](https://github.com/ollama/ollama) - Local LLM runner
- [KinD](https://github.com/kubernetes-sigs/kind) - Kubernetes in Docker
- [Kubernetes](https://github.com/kubernetes/kubernetes) - Kubernetes

## Resources

### Official Documentation
- [K8sGPT Documentation](https://docs.k8sgpt.ai/)
- [Ollama Documentation](https://ollama.ai)
- [KinD Documentation](https://kind.sigs.k8s.io/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [OpenAI API Reference](https://platform.openai.com/docs)
- [Anthropic Claude Documentation](https://www.anthropic.com/claude)

### Learning Resources
- Kubernetes fundamentals
- Container orchestration basics
- LLM and AI concepts
- DevOps best practices

## License

This project is provided as-is for learning and educational purposes.

## Support

### Getting Help

1. **Check Documentation**
   - [README.md](README.md)
   - [Troubleshooting Section](#troubleshooting)
   - [use_cases.md](use_cases.md)

2. **Search Existing Issues**
   - Look for similar problems
   - Check solutions in closed issues

3. **Create an Issue**
   - Use appropriate template (bug/feature/question)
   - Provide detailed information
   - Include error logs if applicable

4. **Community Resources**
   - Official documentation
   - Stack Overflow
   - Community forums

## Changelog History

### Version 1.0.0 (Initial Release)
- Project setup
- Core documentation
- KinD setup automation
- K8sGPT integration
- AI provider support
- Community guidelines

## Roadmap

### Q2 2026
- [ ] GitHub Actions workflows
- [ ] Automated tests
- [ ] Performance benchmarks

### Q3 2026
- [ ] Advanced troubleshooting guide
- [ ] Security best practices
- [ ] Production deployment guide

### Q4 2026
- [ ] Multi-cluster support
- [ ] Custom analyzers guide
- [ ] API documentation

## Acknowledgments

- K8sGPT team for the amazing tool
- Ollama team for local LLM support
- KinD team for Kubernetes in Docker
- Kubernetes community
- All contributors and supporters

---

**Last Updated:** 2026-05-18  
**Project Status:** Active Development  
**Version:** 1.0.0 (In Development)

For more information, visit [GitHub Repository](https://github.com/BabaFakruddin40/k8sagent-ai-integration)
