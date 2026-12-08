# Esercitazione 4 - Microservizi, Docker Compose e Reverse Proxy Nginx

Messa in produzione dell'architettura multiservizi di `SomeBankingApp` dietro un reverse proxy Nginx, in modo da esporre verso l'esterno esclusivamente la porta `80` del proxy e mantenere isolati sulla rete Docker interna `frontend` (porta `80`) e `backend` (porta `8000`).

## Architettura

- **`backend`** (`somebanking-backend:v1`): FastAPI + SQLite (`expose: 8000`). Clona `https://github.com/mmenapace/SomeBankingApp.git` in fase di build.
- **`frontend`** (`somebanking-frontend:v1`): build multi-stage Angular servita da `nginx:alpine` (`expose: 80`). Clona il repository in fase di build e configura `apiUrl` su `/api` per passare dal reverse proxy.
- **`proxy`** (`somebanking-proxy:v1`): Nginx Reverse Proxy (`ports: 80:80`). Instrada `/` al container `frontend` e `/api/` al container `backend` (`http://backend:8000/`).

## Passaggi (Step 0 - 3)

### 1. Build e tag delle immagini (`docker build -t`)

Dalla cartella `es4-compose-reverse-proxy/`:

```bash
docker build -t somebanking-backend:v1 ./backend
docker build -t somebanking-frontend:v1 ./frontend
docker build -t somebanking-proxy:v1 ./proxy
```

### 2. Avvio dello stack con Docker Compose

`docker-compose.yaml` usa i tag definiti sopra (`somebanking-backend:v1`, `somebanking-frontend:v1`, `somebanking-proxy:v1`):

```bash
docker compose up -d
```

*(In alternativa, per compilare e avviare in un unico comando: `docker compose up --build -d`)*

### 3. Verifica

- **Frontend Angular (via Nginx)**: `http://localhost`
- **API Backend (via Reverse Proxy)**: `http://localhost/api/transactions/audit`

Per fermare e rimuovere container e rete:

```bash
docker compose down
```
