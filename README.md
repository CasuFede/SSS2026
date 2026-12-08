# SSS2026 - Strumenti di Sviluppo Software

Repository delle esercitazioni di **Strumenti di Sviluppo Software** (UniGe DIBRIS).

## Struttura

- [`es1-docker-nginx/`](./es1-docker-nginx): **Esercitazione 1 (Docker CLI & Dockerfile)** — Webserver `nginx:alpine` con pagina HTML di login.
- [`es2-somebankingapp/`](./es2-somebankingapp): **Esercitazione 2 (Dockerizzazione Webapp FE/BE)** — Simple Banking Application con backend FastAPI, frontend Angular e `docker-compose.yml`.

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
