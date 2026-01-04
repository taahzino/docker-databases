# 📦 Global Databases (Docker)

This repository contains a **local development database stack** running on Docker using **Docker Compose**.

It provides ready-to-use instances of:

- **MySQL 8.4** (+ phpMyAdmin)
- **PostgreSQL 16**
- **MongoDB 7**

All databases:
- run locally
- expose ports to the host machine
- persist data using Docker volumes
- support easy **backup & restore** via scripts and `npm run` commands

This setup is intended for **local development only**.

---

## 📁 Directory Structure

```text
.
├── compose.yml
├── .env
├── package.json
├── Makefile
├── scripts/
│   ├── backup-logical.sh
│   └── restore-logical.sh
├── backups/
│   └── logical/        # ⚠️ must be created manually (gitignored)
└── README.md
```

---

## ⚠️ Important: Create backup directories

The backup directory is **not tracked by git** and must be created manually.

Run this once:

```bash
mkdir -p backups/logical
```

This folder is listed in `.gitignore` on purpose, because it contains database dumps.

---

## 🚀 Getting Started

### 1️⃣ Start the database stack

```bash
npm run up
```

Verify:

```bash
npm run ps
```

---

## 🌐 Access Details

### phpMyAdmin
- URL: http://localhost:8081
- User: `root`
- Password: *(empty)*

### MySQL
- Host: `127.0.0.1`
- Port: `3306`
- User: `root`
- Password: *(empty)*

### PostgreSQL
- Host: `127.0.0.1`
- Port: `5432`
- User: `postgres`
- Password: *(empty)*
- Database: `dev`

### MongoDB
- Connection string:
```text
mongodb://127.0.0.1:27017
```

---

## 💾 Logical Backups (Recommended)

Logical backups are portable and safe to move between machines.

### Create backups

```bash
npm run backup
```

This creates/updates:

```text
backups/logical/
├── mysql.sql
├── postgres.sql
└── mongo.archive
```

---

## ♻️ Restore Backups

### Restore everything

```bash
npm run restore
```

### Restore individual databases

```bash
npm run restore:mysql
npm run restore:postgres
npm run restore:mongo
```

> ⚠️ Stop any applications using the databases before restoring.

---

## 🧹 Stopping the Stack

```bash
npm run down
```

This **does NOT delete data**.

### ❌ Danger: Data Destruction
The following commands **WILL DELETE ALL DATA**:

```bash
docker compose down -v
make reset
```

Use only if you want a clean slate.

---

## 🧠 Notes & Best Practices

- Versions are **pinned** to avoid breaking changes
- Data is stored in Docker volumes (`global_*`)
- Logical backups are preferred for portability
- Do **not** expose these ports publicly
- Intended for **local development only**

---

## ✅ Requirements

- Docker (OrbStack / Docker Desktop)
- Node.js (for `npm run` scripts)
- macOS / Linux / Windows