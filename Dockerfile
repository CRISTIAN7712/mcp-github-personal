FROM node:20-slim

WORKDIR /app

# Instalar supergateway (convierte stdio MCP → HTTP/SSE)
RUN npm install -g supergateway

EXPOSE 8000

ENV GITHUB_PERSONAL_ACCESS_TOKEN=""

CMD ["supergateway", "--stdio", \
     "docker run --rm -i \
       -e GITHUB_PERSONAL_ACCESS_TOKEN=$GITHUB_PERSONAL_ACCESS_TOKEN \
       ghcr.io/github/github-mcp-server", \
     "--port", "8000"]
