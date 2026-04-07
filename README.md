# Docke dev setup SignBank

Run SignBank locally
locally in Docker with SQLite — no server configuration needed. 

We keep all the necessary server side configuration from ansible repo

---

## Setup

```bash
# 1. Clone the Signbank repo next to these Docker files
git clone https://github.com/yhamidullah/Global-signbank.git repo

# 2. Build and start
docker compose up --build

# 3. Open the app
open http://localhost:8000
# login: admin / admin
```
---

## How it works

```
signbank-docker/
├── repo/                   ← git clone goes here (mounted into container)
├── writable/               ← created automatically (media, db, logs)
├── Dockerfile              ← slim Python 3.12 image + system deps
├── docker-compose.yml      ← mounts repo/ and writable/
├── docker-entrypoint.sh    ← generates settings, migrates, starts uWSGI
├── signbank.ini            ← uWSGI config (HTTP mode, port 8000)
└── README.md
```

On every container start the entrypoint:
1. Validates `repo/` is a real Signbank clone
2. Creates all required `writable/` subdirs
3. Writes `repo/signbank/settings/server_specific/server_specific.py`
   from the environment variables in `docker-compose.yml`
4. Runs `pip install -r requirements.txt` (cached after first run)
5. Runs `migrate` and `collectstatic`
6. Creates the `admin` superuser if not present
7. Starts uWSGI on port 8000

---

## Configuration

Edit the `environment:` block in `docker-compose.yml`:

| Variable | Default | Purpose |
|---|---|---|
| `SECRET_KEY` | `signbank-local-dev-only-change-me` | Django secret key |
| `DEBUG` | `True` | Django debug mode |
| `LANGUAGE_NAME` | `Global` | Signbank instance name |
| `COUNTRY_NAME` | `Local` | Signbank country label |
| `SIGNBANK_URL` | `http://localhost:8000/` | Base URL for links |