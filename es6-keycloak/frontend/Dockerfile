# Stage 1: Clone develop branch & Build Angular production bundle
FROM node:20-alpine AS builder

ARG REPO_URL=https://github.com/mmenapace/SomeBankingApp.git
ARG REPO_BRANCH=develop

RUN apk add --no-cache git && \
    git clone --depth 1 --branch "$REPO_BRANCH" "$REPO_URL" /repo

WORKDIR /repo/frontend

# Instrada le chiamate API attraverso il reverse proxy Nginx su http://localhost:4200/api
RUN sed -i "s|http://127.0.0.1:8000|http://localhost:4200/api|g" src/app/core/auth.ts && \
    npm ci && \
    npm run build

# Stage 2: Serve static files via Nginx on internal port 80
FROM nginx:alpine

COPY --from=builder /repo/frontend/dist/SomeBankingFrontend/browser /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
