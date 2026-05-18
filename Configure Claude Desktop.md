Claude Desktop discovers local tools through a central configuration file. You need to register K8sGPT as an MCP server utilizing stdio communication protocol.

Open your Claude Desktop settings file (claude_desktop_config.json).  

Mac: ~/Library/Application Support/Claude/claude_desktop_config.json

Windows: %APPDATA%\Claude\claude_desktop_config.json

Add the k8sgpt server definition inside the mcpServers block:

```json
{
  "mcpServers": {
    "k8sgpt": {
      "command": "k8sgpt",
      "args": ["serve", "--mcp"],
      "description": "K8sGPT - Kubernetes cluster diagnostics and triage tool",
      "icon": "https://raw.githubusercontent.com/k8sgpt-ai/k8sgpt/main/docs/static/logo.png"
    }
  }
}
```