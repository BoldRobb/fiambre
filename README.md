# fiambre

[![CI](https://github.com/BoldRobb/fiambre/actions/workflows/ci.yml/badge.svg)](https://github.com/BoldRobb/fiambre/actions/workflows/ci.yml)

A payments engine whose books always balance: under concurrent transfers,
repeated requests, and services that go down halfway through.

The money is made up. The problems are not.

## Run it

You need Docker, nothing else.

```bash
docker compose up --build
```

The app answers at <http://localhost:8080/actuator/health>.

## Develop

Java 25. Start only the database and run the app from your IDE:

```bash
docker compose up db
```

The tests bring their own PostgreSQL through Testcontainers, so they only need
Docker running:

```bash
./mvnw verify
```

## Roadmap

- [x] **0. Base** — runs with one command, tests against a real database
- [ ] **1. Ledger** — accounts, entries and transfers that never lose a cent
- [ ] **2. Safe API** — a payment sent twice is charged once
- [ ] **3. Events** — other services hear about every payment through Kafka, exactly as many times as they should
- [ ] **4. Failures** — a bank that times out, and a daily reconciliation that finds every difference
- [ ] **5. Operations** — metrics, load tests and a deployment
- [ ] **6. Demo** — buttons to try to break it
