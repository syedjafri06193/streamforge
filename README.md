# streamforge — distributed event streaming (Kafka-ish)

A realistic **learning-by-building** project: partitioned append-only logs, leader/follower replication (best-effort),
and a tiny controller that assigns leaders and replica sets.

> This is intentionally a minimal, readable implementation — but the repo is structured like a real system.

## Quickstart

```bash
docker compose up
```

### Produce

```bash
curl -sS http://localhost:9001/v1/produce \
  -H 'content-type: application/json' \
  -d '{"topic":"orders","partition":0,"key":"o-1","value":"created","ack":"all"}'
```

If you hit a broker that isn't leader, you'll get a 409 with `leader` URL — retry there.

### Consume

```bash
curl -sS "http://localhost:9001/v1/consume?topic=orders&partition=0&offset=0&max=10"
```

## What’s in here

- **Controller** assigns replica sets from `cluster.json`
- **Broker** stores logs on disk (`/data/<topic>/p<partition>.json`)
- `/v1/produce` writes to leader, `/v1/replicate` appends on followers
- `/v1/consume` reads by offset

## Next realistic upgrades

- real ISR / high-watermark acking
- segment files + compaction
- consumer groups + offset commits
- proper controller quorum (Raft)
