FROM node:20-slim

# Instalar dependencias necesarias
RUN apt-get update && apt-get install -y curl ca-certificates && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Descargar el binario oficial de github-mcp-server (Linux amd64)
RUN curl -L \
  "https://github.com/github/github-mcp-server/releases/latest/download/github-mcp-server_Linux_x86_64.tar.gz" \
  -o mcp.tar.gz \
  && tar -xzf mcp.tar.gz \
  && chmod +x github-mcp-server \
  && rm mcp.tar.gz

# Instalar supergateway
RUN npm install -g supergateway

EXPOSE 8000

CMD ["supergateway", \
     "--stdio", "/app/github-mcp-server stdio", \
     "--port", "8000", \
     "--cors"]
