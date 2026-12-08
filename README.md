# SSS2026 - Strumenti di Sviluppo Software

Repository delle esercitazioni di **Strumenti di Sviluppo Software** (UniGe DIBRIS).

## Struttura

- [`es1-docker-nginx/`](./es1-docker-nginx): **Esercitazione 1 (Docker CLI & Dockerfile)** — Webserver `nginx:alpine` con pagina HTML di login.
- [`es2-somebankingapp/`](./es2-somebankingapp): **Esercitazione 2 (Dockerizzazione Webapp FE/BE)** — Simple Banking Application con backend FastAPI, frontend Angular e `docker-compose.yml`.
- [`es3-azure-vm/`](./es3-azure-vm): **Esercitazione 3 (Cloud Computing - VM Azure)** — Guida ai passaggi su Azure Portal, connessione SSH e script `install-docker.sh`.
- [`es4-compose-reverse-proxy/`](./es4-compose-reverse-proxy): **Esercitazione 4 (Microservizi & Reverse Proxy Nginx)** — Build con `git clone` di FE/BE, reverse proxy Nginx (`/api/` e `/`) e `docker-compose.yaml`.
- [`es5-jenkins/`](./es5-jenkins): **Esercitazione 5 (Automation Server - Jenkins)** — Setup Docker Jenkins LTS + DinD e pipeline dichiarativa in `es5-jenkins/jenkinsfile`.
- [`es6-keycloak/`](./es6-keycloak): **Esercitazione 6 (AuthN/AuthZ con Keycloak)** — Stack FE/BE (`develop`) + Nginx proxy + Keycloak con import del realm `banking`.

## Avvio rapido

### Esercitazione 1

```bash
cd es1-docker-nginx
docker build -t es1-nginx .
docker run -d --name es1-web -p 8080:80 --rm es1-nginx
```

### Esercitazione 2

```bash
cd es2-somebankingapp
docker compose up --build
```

### Esercitazione 3

Vedi [`es3-azure-vm/README.md`](./es3-azure-vm/README.md) e lo script [`es3-azure-vm/install-docker.sh`](./es3-azure-vm/install-docker.sh).

### Esercitazione 4

```bash
cd es4-compose-reverse-proxy
docker build -t somebanking-backend:v1 ./backend
docker build -t somebanking-frontend:v1 ./frontend
docker build -t somebanking-proxy:v1 ./proxy
docker compose up -d
```

### Esercitazione 5 (Jenkins)

```bash
cd es5-jenkins
docker compose up -d --build
```

Poi aprire `http://localhost:8080` e collegare una Pipeline a `es5-jenkins/jenkinsfile`.

### Esercitazione 6 (Keycloak)

```bash
cd es6-keycloak
cp .env.example .env   # imposta KEYCLOAK_ADMIN_PASSWORD
docker compose up -d --build
```

Poi aprire `http://localhost:8080/admin` (console admin) e `http://localhost:4200` (app protetta da Keycloak).
