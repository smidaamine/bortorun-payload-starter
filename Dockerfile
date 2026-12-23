# Builds the app with what is fast to fetch everywhere: the Node image from
# Docker Hub, and pnpm and the packages from the npm registry.
FROM node:22-slim AS base
RUN npm install -g pnpm@10.34.10
WORKDIR /app

FROM base AS deps
COPY package.json pnpm-lock.yaml .npmrc ./
RUN pnpm install --frozen-lockfile

FROM base AS build
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN pnpm run build

FROM node:22-slim
WORKDIR /app
ENV NODE_ENV=production
# Uploaded files go to /app/media, where a volume is mounted.
RUN mkdir -p media .next && chown -R node:node /app
COPY --from=build --chown=node:node /app/.next/standalone ./
COPY --from=build --chown=node:node /app/.next/static ./.next/static
USER node
EXPOSE 3000
ENV PORT=3000
# The server listens where HOSTNAME says, and the machine has one of its own.
CMD ["sh", "-c", "HOSTNAME=0.0.0.0 exec node server.js"]
