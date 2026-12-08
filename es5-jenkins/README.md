# Esercitazione 5 - Automation Server (Jenkins)

Installazione locale di **Jenkins LTS** tramite Docker (con sidecar `docker:dind` per poter eseguire build Docker dalle pipeline, come da documentazione ufficiale `https://www.jenkins.io/doc/book/installing/docker/`) e pipeline dichiarativa in `es5-jenkins/jenkinsfile` (nota: nella slide viene indicato `[root_dir]/jenkins/jenkinsfile`, qui organizzato nella cartella `es5-jenkins/` per uniformità con le altre esercitazioni).

## Contenuto

- **`jenkinsfile`**: pipeline dichiarativa che clona il repository personale `https://github.com/CasuFede/SSS2026.git` ed esegue la build dei 2 Dockerfile di FE e BE (`es2-somebankingapp/backend` e `es2-somebankingapp/frontend`).
- **`Dockerfile`**: estende `jenkins/jenkins:lts` aggiungendo `docker-ce-cli`.
- **`docker-compose.yaml`**: avvia `docker:dind` (`jenkins-docker`) e Jenkins (`jenkins`) su rete dedicata.

## Passaggi eseguiti

### 1. Avvio di Jenkins LTS via Docker

```bash
cd es5-jenkins
docker compose up -d --build
```

### 2. Inizializzazione dell'istanza

Recuperare la password iniziale di sblocco:

```bash
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

Aprire `http://localhost:8080`, inserire la password, installare i **default (suggested) plugins** e creare l'utente amministratore.

### 3. Job Freestyle

Creare un **Freestyle project** (es. `es5-freestyle-check`) con uno step *Execute shell* per verificare ambiente e accesso a Docker (`docker --version && docker info`).

### 4 & 5. Pipeline da `es5-jenkins/jenkinsfile`

Creare un job di tipo **Pipeline** configurato con:
- **Definition**: `Pipeline script from SCM`
- **SCM**: `Git`
- **Repository URL**: `https://github.com/CasuFede/SSS2026.git`
- **Branch Specifier**: `*/main`
- **Script Path**: `es5-jenkins/jenkinsfile`

All'avvio (**Build Now**), Jenkins clona il repository personale ed esegue la build delle due immagini `somebanking-backend:jenkins` e `somebanking-frontend:jenkins`.
