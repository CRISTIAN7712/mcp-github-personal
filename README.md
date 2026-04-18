# MCP GitHub Server (HTTP/SSE Bridge)

This Docker image wraps the official GitHub MCP Server (`ghcr.io/github/github-mcp-server`) and exposes it via HTTP/SSE using `supergateway`.

## 📋 Prerequisites

- **Docker**: Installed and running.
- **GitHub Personal Access Token (PAT)**: Required to authenticate with GitHub APIs.

## 🚀 Getting Started

### 1. Build the Docker Image

Run the following command in the directory containing the `Dockerfile`:

```bash
docker build -t mcp-github .
```

### 2. Run the Container

To run the server, you need to mount the Docker socket (so the container can spin up the MCP server container) and pass your GitHub token:

```bash
docker run -d --name mcp-github-bridge \
  -p 8000:8000 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -e GITHUB_PERSONAL_ACCESS_TOKEN=YOUR_TOKEN_HERE \
  mcp-github
```

*Note: If you are on Windows, you might need to adjust the socket mount or use Docker Desktop's internal socket handling.*

### 3. Connect Your Client

Once the container is running, your MCP client (like Cursor, Windsurf, or Claude Desktop) can connect via:

- **URL**: `http://localhost:8000`
- **Transport**: HTTP/SSE

## 🔧 Configuration

| Environment Variable | Description |
| :--- | :--- |
| `GITHUB_PERSONAL_ACCESS_TOKEN` | Your GitHub PAT with necessary scopes (e.g., `repo`, `read:org`) |

## 📦 What's Inside

- **Base**: `node:20-slim`
- **Bridge**: [supergateway](https://github.com/supercorp-ai/supergateway) (converts stdio MCP to HTTP/SSE)
- **Target**: [GitHub MCP Server](https://github.com/github/github-mcp-server)

---

## 🔒 Security Note

Ensure you do not commit your `.env` files or hardcode your `GITHUB_PERSONAL_ACCESS_TOKEN` in the `Dockerfile` if sharing this repository publicly.
