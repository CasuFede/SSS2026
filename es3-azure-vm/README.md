# Esercitazione 3 - Lancio di una VM Azure e configurazione manuale

Documentazione dei passaggi per creare una macchina virtuale Linux su **Microsoft Azure**, connettersi via **SSH** e installare **Docker Engine** manualmente.

> **Nota di sicurezza**: non caricare mai su Git chiavi private SSH (`.pem`, `id_ed25519`), indirizzi IP reali o credenziali dell'account Azure.

## 1. Creazione della VM su Azure Portal

1. Accedere al portale Azure e creare una nuova **Virtual Machine** (assegnandola a un *Resource Group* dedicato).
2. Selezionare un'immagine Linux (es. **Ubuntu Server LTS**) e scegliere un **tier/size** disponibile (es. serie B `Standard_B1s` o equivalente disponibile nella subscription/regione scelta).
3. In **Administrator account**, configurare l'autenticazione con **SSH public key** (fornendo la propria chiave pubblica, es. `~/.ssh/id_ed25519.pub`, oppure scaricando la chiave `.pem` generata dal portale).
4. In **Networking / Inbound port rules**, consentire il traffico **SSH (porta 22/TCP)** tramite Network Security Group (NSG) e, solo se necessario per testare container web esposti sulla VM, abilitare anche HTTP/HTTPS (`80`/`443`).
5. Avviare la creazione (**Review + create**) e annotare l'indirizzo IP pubblico assegnato alla VM.

## 2. Connessione via SSH

Dal proprio terminale locale:

```bash
# Se si usa una chiave .pem scaricata da Azure, assicurarsi che abbia i permessi corretti
chmod 400 <chiave>.pem

# Connessione SSH alla VM
ssh -i <percorso_chiave_privata> <utente>@<IP_PUBBLICO_VM>
```

## 3. Installazione manuale di Docker sulla VM

Una volta connessi via SSH sulla VM Ubuntu, è possibile eseguire lo script [install-docker.sh](./install-docker.sh) oppure eseguire i comandi passo passo:

```bash
chmod +x install-docker.sh
./install-docker.sh
```

In alternativa, eseguire manualmente i comandi contenuti in [install-docker.sh](./install-docker.sh) per configurare il repository APT ufficiale di Docker, installare `docker-ce`, `docker-ce-cli`, `containerd.io`, `docker-buildx-plugin` e `docker-compose-plugin`, e aggiungere il proprio utente al gruppo `docker`.

### Verifica dell'installazione

```bash
# Dopo un nuovo login SSH (per applicare il gruppo docker)
docker --version
docker compose version
docker run --rm hello-world
```

## 4. Pulizia risorse

Al termine dell'esercitazione, arrestare (deallocare) o eliminare la VM / il *Resource Group* dal portale Azure per evitare consumi residui di credito.
