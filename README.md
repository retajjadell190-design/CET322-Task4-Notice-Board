# CET322 Task 4 — Container Engineer (Course Notice Board)

This package combines Samer's updated Node.js/Express Course Notice Board application with the Task 4 Docker infrastructure.

## What is included
- Node.js 22 application image (`app/Dockerfile`)
- PostgreSQL 16 database
- Docker Compose bridge network: `noticeboard-network`
- Persistent named volume: `noticeboard_data`
- PostgreSQL schema initialization from `app/db/postgres.sql` on first database-volume creation
- Database backup and restore scripts for PowerShell and shell

## Start
1. Install and start Docker Desktop.
2. Open a terminal in this folder.
3. Optionally copy `.env.example` to `.env` and change `DB_PASSWORD`.
4. Run:

   ```bash
   docker compose up --build -d
   ```
5. Open `http://localhost:3000`.
6. Check `http://localhost:3000/health` and `http://localhost:3000/ready`.

The application uses the PostgreSQL service name `db` on the Compose network. The app waits for PostgreSQL to become healthy before starting. The schema script is automatically applied only when PostgreSQL initializes a new empty data volume. If reusing an existing volume that lacks the `notices` table, apply `app/db/postgres.sql` manually using `psql`.

## Verify

```bash
docker compose ps
docker network inspect task4_merged_noticeboard-network
docker volume ls
```

Post a notice in the web page, then run `docker compose down` (do not add `-v`) and `docker compose up -d`. The notice should remain because PostgreSQL uses the named volume.

## Backup and restore

PowerShell:

```powershell
.\backup.ps1
.\restore.ps1 -BackupFile .\backups\notice_board_YYYYMMDD_HHMMSS.sql
```

Linux/macOS:

```bash
chmod +x backup.sh restore.sh
./backup.sh
./restore.sh backups/notice_board_YYYYMMDD_HHMMSS.sql
```

## Build the Docker image

```bash
docker build -t retaj-course-notice-board:1.0 ./app
docker image ls retaj-course-notice-board
```

For Docker Hub, replace `YOUR_DOCKERHUB_USERNAME` with the account username after logging in:

```bash
docker tag retaj-course-notice-board:1.0 YOUR_DOCKERHUB_USERNAME/course-notice-board:1.0
docker push YOUR_DOCKERHUB_USERNAME/course-notice-board:1.0
```

Do not send Docker Hub passwords in chat. Authenticate locally with `docker login`.

## Important verification note
The source files and container configuration are prepared, but the image is not represented as built, run-tested, or pushed. Those steps require Docker Engine and (for publishing) the team's Docker Hub account. Capture actual command output/screenshots and the backup demonstration on the team's machine.
