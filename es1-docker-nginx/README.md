# Esercitazione 1 - Docker CLI & Dockerfile

Deploy locale di un webserver `nginx:alpine` che serve una pagina HTML statica con form di login (`index.html`).

## Comandi Docker

```bash
# Build dell'immagine
docker build -t es1-nginx .

# Avvio del container (porta host 8080 -> container 80)
docker run -d --name es1-web -p 8080:80 --rm es1-nginx
```

Apri `http://localhost:8080` nel browser.
