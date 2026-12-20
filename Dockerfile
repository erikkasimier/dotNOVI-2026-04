# Stage 1 - Build
FROM node:24-alpine3.25 AS build

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev


# Stage 2 - Minimal runtime
FROM alpine:3.25 AS runtime

# Install runtime libraries and security updates
RUN apk upgrade --no-cache && \
    apk add --no-cache libstdc++ libgcc ca-certificates

# Create non-root application user
RUN addgroup -g 1000 node && \
    adduser -D -u 1000 -G node node

WORKDIR /app

ENV NODE_ENV=production

# Copy only the Node.js binary
COPY --from=build /usr/local/bin/node /usr/local/bin/node

# Copy application dependencies and source code
COPY --from=build /app/node_modules ./node_modules
COPY package.json ./
COPY src ./src

USER node

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD node -e "fetch('http://127.0.0.1:3000/health').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"

CMD ["node", "src/index.js"]
