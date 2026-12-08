# Stage 1: Clone & Build Angular production bundle
FROM node:20-alpine AS builder

ARG REPO_URL=https://github.com/mmenapace/SomeBankingApp.git

RUN apk add --no-cache git && \
    git clone --depth 1 "$REPO_URL" /repo

WORKDIR /repo/frontend

# Instrada le chiamate API attraverso il reverse proxy Nginx (/api)
RUN sed -i "s|http://127.0.0.1:8000|/api|g" src/app/core/services/bank.services.ts && \
    npm ci && \
    npm run build

# Stage 2: Serve static files via Nginx on internal port 80
FROM nginx:alpine

COPY --from=builder /repo/frontend/dist/SomeBankingFrontend/browser /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
