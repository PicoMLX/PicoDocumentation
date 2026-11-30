---
name: pico-server-conversations
description: "Store and sync chat history through Pico AI Server's Conversations API. Manage conversation items, branches, groups, and live change events."
keywords:
  - /v1/conversations
  - conversation groups
  - history sync
  - branches
  - conversation events
  - stored messages
  - accounts required
---

# Use the Conversations API

- The Conversations API requires **Require Sign-In** and an account key. Each account owns its own stored conversations. With accounts disabled, these routes return 501.
- Use `/v1/conversations` to list or create conversations and `/v1/conversations/{id}` to retrieve, update, or delete a conversation. Use the `items` routes for messages and related items.
- For stored branches, choose the branch or item options documented in the reference before an update or deletion. Check which branch or descendants the operation affects.
- Use `/v1/conversation_groups` for sidebar group management. Subscribe to `GET /v1/conversation_events` for server-sent change notices, then refresh affected records as needed.
- Saved conversations and request recording serve different purposes. Changing request history settings does not replace conversation API operations.

[Conversations API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/conversations/conversations-api.md)
