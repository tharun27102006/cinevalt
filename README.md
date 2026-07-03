# CineVault Backend

Express + TypeScript API scaffold for the enterprise movie ticket booking platform.

## What is included

- Helmet, CORS, compression, and rate limiting
- JWT/RBAC-ready auth route structure
- Prisma schema for movies, bookings, payments, seat locks, and email queue
- BullMQ queue scaffold for booking confirmations
- Docker and Docker Compose setup

## Local development

```bash
npm install
cp .env.example .env
npm run prisma:generate
npm run dev
```

## Build

```bash
npm run build
```

## Docker

```bash
docker compose up --build
```

## Next implementation steps

- Connect Prisma client to the schema and seed reference data
- Implement JWT auth, RBAC middleware, and secure cookies
- Add transaction-based booking creation with seat locking
- Wire payment verification and email queue processing
- Build aggregated admin analytics endpoints with caching
