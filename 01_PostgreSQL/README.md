# PostgreSQL in Docker (Beginner Demo)

Spin up PostgreSQL 16 and pgAdmin with one `docker compose` command, load a few helpful rows, and run a quick query to confirm everything is working. This folder is the starting point for the TelRich Data Docker series.

![Postgres-Docker](Postgres-Docker.drawio.png)

## What You Need
- Docker Desktop (or Docker Engine) running
- Ports `5432` and `8080` available

## 3-Step Setup
1. Open a terminal in `01_PostgreSQL`.
2. Start the containers:
   ```bash
   docker compose up -d
   ```
   > Use `docker-compose` if you are on the legacy CLI.
3. After ~10 seconds, open pgAdmin at [http://localhost:8080](http://localhost:8080).
   - Email: `admin@admin.com`
   - Password: `admin`
   - Add a new server pointing to host `postgres-db`, username `postgres`, password `mypassword`.

## Check That It Works
- Run `docker compose ps` to make sure both containers show `Up`.
- In pgAdmin (or the terminal), execute:
  ```sql
  SELECT * FROM customer_order_totals;
  ```
  You should see three customers with simple order totals.

## Demo Queries
`sample-data/demo_queries.sql` contains the exact statements used in the tutorial. Run them with:
```bash
docker compose exec -T postgres psql -U postgres -d analytics_db < sample-data/demo_queries.sql
```
or copy/paste them in pgAdmin's query editor.

## Shut Down & Reset
```bash
# Stop the containers (data stays on your machine)
docker compose down

# Stop and remove the stored database files
docker compose down -v
```

## Folder Contents
````
01_PostgreSQL/
├── docker-compose.yml        # Two-container setup (PostgreSQL + pgAdmin)
├── sample-data/
│   ├── init.sql              # Minimal seed data loaded automatically
│   └── demo_queries.sql      # Queries used in the video
└── README.md
````

Happy learning! Continue to the next tool once you're comfortable starting, checking, and stopping this stack.
