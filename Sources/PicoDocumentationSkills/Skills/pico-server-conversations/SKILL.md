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
  - saved citations
  - accounts required
---

# Use the Conversations API

- The Conversations API requires sign-in to be on (**Settings → Server → Allow Access For → Only People You Invite**) and an account key. Each account owns its own stored conversations. With accounts disabled, these routes return 501.
- Use `/v1/conversations` to list or create conversations and `/v1/conversations/{id}` to retrieve, update, or delete a conversation. Use the `items` routes for messages and related items.
- Supply `X-Pico-Conversation-Id` with `X-Pico-Item-Id` on Chat Completions or Responses to give tools a saved chat's workspace. Clients still send history and save their own items. The optional `X-Pico-Time-Zone` takes an IANA identifier.
- The `highlights` array on a message stores Web Chat passage marks. Omit the field on edit to keep it, supply an array to replace it, or send `null` to clear it.
- Save citations in `annotations` on the assistant's single `output_text` part. To retain `pico_search` on the item, send `X-Pico-Extensions: search-v1` on both reads and writes. Keep the requested depth and the returned document and web results. Remap each document detail to output and content index zero and its saved annotation index. Replacing the text clears omitted citations and details.
- For stored branches, choose the branch or item options documented in the reference before an update or deletion. Check which branch or descendants the operation affects.
- Use `/v1/conversation_groups` for sidebar group management. Subscribe to `GET /v1/conversation_events` for server-sent change notices, then refresh affected records as needed.
- Saved conversations and request recording serve different purposes. Changing request history settings does not replace conversation API operations.

[Conversations API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/conversations/conversations-api.md)
