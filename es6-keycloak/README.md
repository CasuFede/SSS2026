# Esercitazione 6 - Authentication & Authorization con Keycloak

Integrazione di **Keycloak** (OAuth 2.0 / OIDC + PKCE) nello stack `SomeBankingApp` utilizzando il branch `develop` di `mmenapace/SomeBankingApp` e Docker Compose.

## Architettura

- **`keycloak`** (`quay.io/keycloak/keycloak:26.3.5`): avvio in `start-dev --import-realm` su `http://localhost:8080`, importa il realm applicativo [`keycloak/banking-realm.json`](./keycloak/banking-realm.json) e legge le credenziali amministratore da `.env` (non tracciato su Git, vedi [`.env.example`](./.env.example)).
- **`backend`** (`somebanking-backend:develop`): clona il branch `develop` in fase di build e valida i Bearer JWT (RS256, `iss`, `aud: banking-api`, `exp`) tramite le chiavi pubbliche JWKS di Keycloak.
- **`frontend`** (`somebanking-frontend:develop`): clona il branch `develop`, configura `apiUrl` su `http://localhost:4200/api` e compila Angular per il reverse proxy.
- **`proxy`** (`somebanking-proxy:develop`): Nginx reverse proxy su `http://localhost:4200` (`/` → `frontend:80`, `/api/` → `backend:8000/`).

## Passaggi (Step 1 - 5)

### 1. Creare il file `.env` locale

```bash
cd es6-keycloak
cp .env.example .env
# Impostare KEYCLOAK_ADMIN_USER e KEYCLOAK_ADMIN_PASSWORD in .env
```

### 2. Avviare tutto lo stack con Docker Compose

```bash
docker compose up -d --build
```

### 3. Accesso admin realm (`master`) e creazione utente nel realm `banking`

1. Aprire la console admin di Keycloak su `http://localhost:8080/admin` ed effettuare il login al realm **`master`** con le credenziali configurate in `.env`.
2. Selezionare il realm **`banking`** dal menu in alto a sinistra.
3. Creare un nuovo utente in **Users** → **Add user**, impostare una password in **Credentials** (non temporanea) e abilitare **Email verified** (necessario per visualizzare i saldi sulla dashboard di SomeBankingApp).

### 4. Login ai servizi

1. Aprire `http://localhost:4200`: il frontend reindirizza automaticamente alla pagina di login OIDC/PKCE di Keycloak nel realm `banking`.
2. Effettuare il login con l'utente appena creato per accedere a Dashboard e Administration tramite token Bearer validati dal backend.

Per fermare lo stack:

```bash
docker compose down
```
