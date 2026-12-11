FROM node:22-alpine

WORKDIR /app

COPY package.json ./
COPY bin ./bin

RUN chmod +x /app/bin/vuto-mcp.mjs

ENTRYPOINT ["node", "/app/bin/vuto-mcp.mjs"]
