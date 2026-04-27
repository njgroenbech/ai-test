# WebSocket Knowledge

Use this pack when the project depends on long-lived duplex connections.

This pack is advisory-only for generic starter files and CI jobs because
protocols and transport boundaries vary widely across projects.

## Core Rules

- Define message schemas explicitly.
- Plan for reconnects, stale sessions, and duplicate delivery.
- Keep authentication and authorization explicit for the connection lifecycle.
- Decide which messages must be ordered and which can be eventual.
- Design heartbeat and timeout behavior intentionally.

## Reliability Notes

- Be clear about client reconnect strategy.
- Think about backpressure and slow consumers.
- Prefer observable protocol events over silent failure.
- Test disconnect, reconnect, and partial delivery cases.

Example contract shape:

```json
{
  "type": "presence.updated",
  "payload": {
    "user_id": "123",
    "status": "online"
  }
}
```

Keep event names stable and version contracts when payload shape changes.
