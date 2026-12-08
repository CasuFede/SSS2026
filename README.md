# SSS2026 - Strumenti di Sviluppo Software

Repository delle esercitazioni di **Strumenti di Sviluppo Software** (UniGe DIBRIS):

- **Esercitazione 1 (Docker CLI & Dockerfile)**: `Dockerfile` e `index.html` nella root (webserver `nginx:alpine` con pagina di login).
- **Esercitazione 2 (Webapp FE/BE Dockerizzata - Simple Banking Application)**: cartelle `backend/` (FastAPI) e `frontend/` (Angular) con `docker-compose.yml`.

---

# Simple Banking Application (Esercitazione 2)

This project contains a FastAPI banking API and an Angular frontend. The frontend calls the API at `http://127.0.0.1:8000`.

## Requirements

- Docker & Docker Compose (for containerized execution)
- Or, for local execution without Docker:
  - Python 3.10 or later
  - Node.js and npm (for the frontend)

## Run with Docker Compose

Build and start both containers connected via the `banking-network` bridge network:

```bash
docker compose up --build
```

- Frontend: `http://localhost:4200`
- Backend API & Swagger docs: `http://127.0.0.1:8000/docs`

To stop and remove containers and network:

```bash
docker compose down
```

## Run manually with Docker CLI & Network

```bash
# 1. Create the dedicated bridge network
docker network create banking-network

# 2. Build the images
docker build -t somebanking-backend ./backend
docker build -t somebanking-frontend ./frontend

# 3. Run both containers on the network
docker run -d --name banking-backend --network banking-network -p 8000:8000 somebanking-backend
docker run -d --name banking-frontend --network banking-network -p 4200:4200 somebanking-frontend
```

## Run locally without Docker

Start the backend and frontend in separate terminals.

### 1. Start the backend

From the `backend` directory, create and activate a virtual environment, then install the API dependencies:

```bash
cd backend
python -m venv .venv
source .venv/bin/activate
python -m pip install fastapi sqlalchemy uvicorn
uvicorn main:app --reload
```

The API is available at `http://127.0.0.1:8000`. Interactive API documentation is at `http://127.0.0.1:8000/docs`.

The SQLite database is stored in `backend/bank.db`. If it does not exist, the application creates it on startup.

### 2. Start the frontend

In a second terminal, change to `frontend` and install the dependencies:

```bash
cd frontend
npm ci
npm start
```

Open `http://localhost:4200` in your browser. The backend allows requests from this local frontend origin.

## Notes

This application is a demonstration backend, not a production banking system. It uses a local SQLite database and includes a starter balance when creating a user.
