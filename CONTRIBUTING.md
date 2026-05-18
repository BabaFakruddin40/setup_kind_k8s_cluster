# Contributing to K8sAgent AI Integration

Thank you for your interest in contributing! This document provides guidelines and instructions for contributing to this project.

## 🎯 How to Contribute

### 1. **Report Bugs**
- Use the [Bug Report](/.github/ISSUE_TEMPLATE/bug_report.yml) template
- Provide detailed steps to reproduce
- Include environment information (Ollama/OpenAI/Claude)
- Attach logs and error messages

### 2. **Request Features**
- Use the [Feature Request](/.github/ISSUE_TEMPLATE/feature_request.yml) template
- Describe the use case and problem it solves
- Provide examples and alternatives
- Wait for community feedback

### 3. **Ask Questions**
- Use the [Question](/.github/ISSUE_TEMPLATE/question.yml) template
- Search existing issues first
- Provide context and error logs
- Be specific and clear

### 4. **Submit Code Changes**
- Fork the repository
- Create a feature branch
- Follow the guidelines below
- Submit a pull request

## 🚀 Getting Started

### Prerequisites
- Docker and kubectl installed
- Git knowledge
- Familiarity with Kubernetes basics
- Understanding of the project scope

### Development Setup

1. **Fork the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/k8sagent-ai-integration.git
   cd k8sagent-ai-integration
   ```

2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make changes and test locally**
   ```bash
   # For shell scripts
   bash setup-kind-cilium.sh
   
   # For documentation
   # Preview markdown locally
   ```

4. **Commit your changes** (see guidelines below)

5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request**
   - Use the PR template
   - Link related issues
   - Describe changes clearly

## 📝 Commit Message Guidelines

### Format
```
type(scope): subject

body

footer
```

### Types
- **docs**: Documentation changes
- **feat**: New feature
- **fix**: Bug fix
- **refactor**: Code refactoring
- **test**: Test additions/updates
- **chore**: Build, CI, dependencies

### Examples
```
docs(ollama): add missing setup steps for MacOS

- Added Homebrew installation method
- Documented memory requirements
- Added troubleshooting section

Fixes #123
```

## 🧪 Testing

### Before Submitting PR

1. **Test shell scripts**
   ```bash
   bash -n script.sh  # Syntax check
   bash script.sh     # Test execution
   ```

2. **Validate Kubernetes YAML**
   ```bash
   kubectl apply -f file.yaml --dry-run=client
   ```

3. **Check markdown**
   - Valid markdown syntax
   - All links working
   - Proper formatting

4. **Test locally**
   - Follow all steps in your documentation
   - Verify they work as described
   - Test on different systems if possible

## 📖 Documentation Guidelines

### Writing Documentation

- **Use clear, simple language** - Avoid jargon or explain it
- **Provide examples** - Include command examples and output
- **Add troubleshooting** - Document common issues and solutions
- **Keep it organized** - Use headings and bullet points
- **Use code blocks** - Properly format code snippets
- **Link to resources** - Reference official documentation

### Documentation Structure
```markdown
# Title

## Overview
Brief description

## Prerequisites
- Item 1
- Item 2

## Steps
1. First step
2. Second step

## Verification
How to verify it worked

## Troubleshooting
Common issues and solutions

## References
Links to official docs
```

### Markdown Tips
```markdown
# H1 - Main title
## H2 - Section
### H3 - Subsection

- Bullet point
- Another point

1. Numbered item
2. Another item

`inline code`

\`\`\`bash
code block
\`\`\`

[Link text](url)

![Alt text](image-url)

| Column 1 | Column 2 |
|----------|----------|
| Data     | Data     |
```

## 🔍 Code Review Process

### What Reviewers Look For

1. **Clarity** - Is the change clear and understandable?
2. **Testing** - Has it been tested? Do tests pass?
3. **Documentation** - Is it documented properly?
4. **Consistency** - Does it follow project style?
5. **Scope** - Is the change focused and not too broad?

### Responding to Feedback

- Be respectful and open to suggestions
- Ask questions if feedback is unclear
- Make requested changes promptly
- Thank reviewers for their time

## 📁 Project Structure

```
k8sagent-ai-integration/
├── .github/                          # GitHub templates and workflows
│   ├── ISSUE_TEMPLATE/              # Issue templates
│   └── pull_request_template.md      # PR template
├── README.md                         # Main documentation
├── CONTRIBUTING.md                  # This file
├── CODE_OF_CONDUCT.md              # Community guidelines
├── CHANGELOG.md                     # Version history
│
├── setup-kind-cilium.sh             # KinD cluster setup
├── install-K8sGPT.md                # K8sGPT installation
├── ollama.md                        # Ollama guide
├── Configuring_K8sGPT_with_ollama.md # K8sGPT + Ollama
├── Configure Claude Desktop.md      # Claude integration
├── use_cases.md                     # Real-world examples
│
├── k8sgpt.yaml                      # K8sGPT config
├── nginx-deployment.yaml            # Sample deployment
└── .gitignore                       # Git ignore rules
```

## 🎓 Learning Resources

### Official Documentation
- [K8sGPT Docs](https://docs.k8sgpt.ai/)
- [Ollama GitHub](https://github.com/ollama/ollama)
- [KinD Docs](https://kind.sigs.k8s.io/)
- [Kubernetes Docs](https://kubernetes.io/docs/)

### Community
- Check existing issues before creating new ones
- Search documentation before asking questions
- Help answer others' questions
- Share your use cases

## 💡 Contribution Ideas

### Documentation
- [ ] Add troubleshooting guides
- [ ] Create video tutorials
- [ ] Translate documentation
- [ ] Add more use cases
- [ ] Improve existing guides

### Features
- [ ] Add more deployment examples
- [ ] Create automation scripts
- [ ] Build helper tools
- [ ] Add monitoring examples

### Community
- [ ] Answer questions in issues
- [ ] Review pull requests
- [ ] Share your experience
- [ ] Report bugs

## ⚖️ License

By contributing to this project, you agree that your contributions will be licensed under the same license as the project.

## ❓ Questions?

- Check [README.md](README.md) for project overview
- Review existing issues and discussions
- Read other documentation files
- Create a new question using the template

## 🙏 Thank You!

Your contributions help make this project better for everyone. We appreciate your time and effort!

---

**Happy Contributing! 🚀**
