<p align="center">
  <img src="app_mobile/assets/images/app_icon.png" width="120" alt="Nexus Logo">
</p>
<h1 align="center">Nexus: Consciencia Digital</h1>

<p align="center">
  <a href="#features"><strong>Features</strong></a> ·
  <a href="#architecture"><strong>Architecture</strong></a> ·
  <a href="#getting-started"><strong>Getting Started</strong></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue.svg?logo=flutter" alt="Flutter">
  <img src="https://img.shields.io/badge/Node.js-20.x-green.svg?logo=node.js" alt="Node.js">
  <img src="https://img.shields.io/badge/Database-MySQL-orange.svg?logo=mysql" alt="MySQL">
</p>

Nexus is a cyberpunk-themed, AI-driven social network. It introduces innovative features like "Reality Layers" (AR-based location interactions), Voice Cloning, and dynamic "Karma" scoring to encourage authenticity.

---

## 🚀 Features
- **Echo (Digital Twin)**: Train an AI clone of yourself to interact with others on your behalf using Vector Search and Generative AI.
- **Reality Layers**: Drop and discover posts in specific geographical locations with AR features.
- **Karma System**: Gamified metrics (Authenticity, Community, Contribution) for verifying users.
- **Offline-First Resilience**: Posts and likes sync via Isar local DB when connectivity drops, using Optimistic UI.
- **Full Monetization Ready**: Integrated with RevenueCat, Stripe, Google Wallet, and Apple Pay.

## 🏗 Architecture
Nexus uses a Monorepo strategy:
- **/app_mobile**: Flutter Mobile Client (Riverpod, Dio, Isar)
- **/back**: Node.js/Express Backend (Sequelize, MySQL, Socket.io)

```text
📦 Nexus Monorepo
 ┣ 📂 app_mobile          # Flutter application (Frontend)
 ┣ 📂 back                # Express server (Backend)
 ┣ 📂 Docs                # Architecture specs
 ┣ 📜 docker-compose.yml  # API + MySQL + Redis Stack for a single server
 ┗ 📜 .env.example        # Variables for docker-compose
```

## 🛠 Getting Started

Each part has its own environment file. Backend secrets never go into the app.

- `back/.env` from `back/.env.example`
- `app_mobile/.env` from `app_mobile/.env.example`
- `.env` (repo root, only for Docker) from `.env.example`

### 1. Backend (local)
Requires Node.js 20+, MySQL 8 and Redis Stack (RediSearch is used for vector search).
```bash
cd back
cp .env.example .env   # fill in DB_* and JWT_SECRET at least
npm ci
npm run db:create
npm run db:migrate
npm run db:seed
npm run dev
```

Tests need a MySQL test database with migrations applied (`DB_NAME=nexus_test`):
```bash
npm run lint
npm test
```

### 2. Backend with Docker
```bash
cp .env.example .env
cp back/.env.example back/.env
docker compose up -d --build
```
Migrations run automatically before the API starts. The API listens on `127.0.0.1:3000`;
put a reverse proxy with TLS (Nginx, Caddy) in front of it.

### 3. Mobile App Setup
```bash
cd app_mobile
flutter pub get
# Generate Riverpod/Freezed files
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## 🔐 Security
- Powered by `freerasp` (Anti-Tampering/Root/Jailbreak detection on mobile).
- Strict environment validation via `envalid` on Node.js.
- CI runs lint, migrations, tests and a dependency audit on every pull request.
