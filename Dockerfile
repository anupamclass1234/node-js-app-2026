FROM node:18-slim

ENV NODE_ENV=production
WORKDIR /app

# Copy manifests first so the dependency layer is cached
COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

# Copy the rest of the source, owned by the non-root "node" user
COPY --chown=node:node . .

USER node
EXPOSE 3000
CMD ["node", "server.mjs"]
