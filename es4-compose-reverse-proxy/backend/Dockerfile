FROM python:3.10-slim

ARG REPO_URL=https://github.com/mmenapace/SomeBankingApp.git

WORKDIR /app

RUN apt-get update && \
    apt-get install -y --no-install-recommends git && \
    rm -rf /var/lib/apt/lists/* && \
    pip install --no-cache-dir fastapi sqlalchemy uvicorn && \
    git clone --depth 1 "$REPO_URL" /tmp/repo && \
    cp -r /tmp/repo/backend/. /app/ && \
    rm -rf /tmp/repo /app/__pycache__

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
