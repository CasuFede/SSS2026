FROM python:3.11-slim

ARG REPO_URL=https://github.com/mmenapace/SomeBankingApp.git
ARG REPO_BRANCH=develop

WORKDIR /app

RUN apt-get update && \
    apt-get install -y --no-install-recommends git && \
    rm -rf /var/lib/apt/lists/* && \
    git clone --depth 1 --branch "$REPO_BRANCH" "$REPO_URL" /tmp/repo && \
    cp -r /tmp/repo/backend/. /app/ && \
    rm -rf /tmp/repo /app/__pycache__ && \
    pip install --no-cache-dir -r requirements.txt && \
    sed -i 's|jwks = PyJWKClient(f"{issuer}/protocol/openid-connect/certs")|jwks = PyJWKClient(os.environ.get("KEYCLOAK_JWKS_URL", f"{issuer}/protocol/openid-connect/certs"))|' auth.py

EXPOSE 8000

CMD ["fastapi", "run", "main.py", "--host", "0.0.0.0", "--port", "8000"]
