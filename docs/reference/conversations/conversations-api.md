---
title: Conversations API
sidebar_position: 4
---

## Summary
The Conversations API stores chats on the server so that a client — including the web chat bundled with Pico AI Server — can save, list, branch, and reopen conversations. It follows OpenAI's [Conversations API](https://platform.openai.com/docs/api-reference/conversations) and adds Pico fields for the web UI's chats, sidebar groups, and a change-notice stream.

Chats are stored per account, so these routes work **only when user accounts are enabled** (sign-in required, under **Settings → Server → Allow access for**). When sign-in isn't required, every route answers `501 Not Implemented` — except the no-account [share-link routes](#read-a-chat-by-link), which answer `404` so they never reveal whether a token exists.

## Endpoints

| Method | Path | Notes |
| --- | --- | --- |
| `GET` | `/v1/conversations` | List the caller's chats, most recently modified first |
| `POST` | `/v1/conversations` | Create a chat, optionally forking another |
| `GET` | `/v1/conversations/{conversation_id}` | Retrieve a chat |
| `POST` | `/v1/conversations/{conversation_id}` | Partial update |
| `DELETE` | `/v1/conversations/{conversation_id}` | Delete a chat and its items |
| `GET` | `/v1/conversations/{conversation_id}/items` | List items on every branch |
| `POST` | `/v1/conversations/{conversation_id}/items` | Add items (all or none) |
| `GET` | `/v1/conversations/{conversation_id}/items/{item_id}` | Retrieve one item |
| `POST` | `/v1/conversations/{conversation_id}/items/{item_id}` | Partial item edit |
| `DELETE` | `/v1/conversations/{conversation_id}/items/{item_id}` | Delete one item |
| `GET` | `/v1/conversation_groups` | List the caller's sidebar groups, newest first |
| `POST` | `/v1/conversation_groups` | Create a group |
| `POST` | `/v1/conversation_groups/{group_id}` | Rename a group |
| `DELETE` | `/v1/conversation_groups/{group_id}` | Delete a group (its chats stay, ungrouped) |
| `GET` | `/v1/conversation_events` | Stream change notices (Server-Sent Events) |
| `GET` | `/v1/conversations/{conversation_id}/sharing` | Read who may read a chat (owner only) |
| `POST` | `/v1/conversations/{conversation_id}/sharing` | Set the readers and the link (owner only) |
| `GET` | `/v1/pico/shared_chats` | List chats shared with the caller, and who reads the caller's own |
| `GET` | `/v1/pico/shared_chats/{conversation_id}` | Read a chat shared with the caller |
| `GET` | `/v1/pico/share_links/{token}` | Read a chat by its link, without an account |

## Authentication

Because the API runs only when user accounts are enabled, every request needs a token. Send the account's API key as either header:

```text
Authorization: Bearer <api-key>
X-API-Key: <api-key>
```

- The authenticated account owns everything a request creates and is the only account whose chats it can see. Another account's record answers `404`, like a missing one.
- A missing or invalid token answers `401`.
- A token that belongs to an account that can't own chats (for example an agent's) answers `403`.

## Identifiers and timestamps

- **IDs are made by the client.** Each `id` — for a conversation, item, or group — must be a lowercase UUID version 4. The server rejects any other form with `400 invalid_id`.
- `created_at` is in Unix **seconds**. Every other time field ends in `_ms` and is in **milliseconds** since the Unix epoch. Incoming `_ms` values must be from `0` through `253402300799999` (the end of the year 9999).

## Optimistic concurrency

Update, rename, and item-edit requests accept an optional `if_version`. When it does not match the record's current `version`, the request is refused with `409 stale_version`, and the error body carries `current`: the record as it stands now.

A conversation's `version` moves only when its name changes; its `last_modified_ms` moves when items are added.

## Objects

### Conversation

```json
{
  "id": "0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d",
  "object": "conversation",
  "created_at": 1743180000,
  "last_modified_ms": 1743180000000,
  "version": 1,
  "name": "My chat",
  "metadata": {},
  "current_item_id": null,
  "pinned": false,
  "archived": false,
  "group_id": null,
  "forked_from_conversation_id": null,
  "settings": {}
}
```

- `current_item_id` is the owner's last-used branch, the default when the chat is reopened.
- `settings` holds the web UI's per-chat settings and is opaque to the server.
- `metadata` is a flat map of strings.
- Nullable fields (`current_item_id`, `group_id`, `forked_from_conversation_id`) are always present, as `null` when unset.
- `archived` is a boolean. An archived conversation stays stored but is excluded from [cross-chat](../../user-guide/webui/work-across-chats.md) search, reads, and sends; set `archived` back to `false` to restore it. Archiving is not deletion — the chat and its items are kept. Set it with [Update a conversation](#update-a-conversation).

### Conversation item (message)

```json
{
  "id": "1c2d3e4f-5a6b-4c7d-8e9f-0a1b2c3d4e5f",
  "type": "message",
  "role": "user",
  "status": "completed",
  "content": [{ "type": "input_text", "text": "Hello" }],
  "message_type": "text",
  "parent_id": null,
  "children_ids": [],
  "timestamp_ms": 1743180000000,
  "version": 1
}
```

- `content` is exactly one text part: `input_text` for user, system, and tool items; `output_text` for assistant items.
- `children_ids` is derived by the server. Sending it is an error.
- Items form a tree through `parent_id`; the first item (the root) has none.
- Assistant items may also carry `model`, `reasoning_content`, `tool_calls`, and `timings`; tool items may carry `tool_call_id`. These are stored as sent.
- An assistant message posted by a [scheduled task](../scheduled-tasks-api.md) carries a server-written `scheduled_task` object with `task_id`, `title`, `kind` (`message` or `run`), `due_at_ms` (Unix milliseconds), `is_late`, and `is_failure`. Use `due_at_ms` to show the scheduled time when delivery was delayed.
- Any message may also carry `highlights`: an array of passages a reader marked in the message, which the bundled web chat uses to restore the marks when the chat is reopened. The web UI owns each entry (for example `{ id, quote, prefix, suffix, start, createdAt }`); the server stores the array as sent, does not validate its entries, and copies it when the message is forked.

### Conversation group

```json
{
  "id": "2d3e4f5a-6b7c-4d8e-9f0a-1b2c3d4e5f6a",
  "object": "conversation_group",
  "name": "Work",
  "created_at_ms": 1743180000000,
  "updated_at_ms": 1743180000000,
  "version": 1
}
```

### List envelope

List routes answer with OpenAI's list envelope. Lists come back whole, so `has_more` is always `false`.

```json
{ "object": "list", "data": [], "first_id": null, "last_id": null, "has_more": false }
```

## Conversations

### Create a conversation

Required: `id` (a lowercase UUID v4) and `name`. Optional: `pinned`, `group_id`, `settings`, `metadata`, and `fork_from` to copy items from another chat.

```bash
curl http://127.0.0.1:7426/v1/conversations \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "id": "0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d",
    "name": "My chat"
  }'
```

To fork another chat, send `fork_from` with the source `conversation_id`, the `item_id` to copy down to, and an optional `include_attachments` (default `false`):

```json
{
  "id": "3e4f5a6b-7c8d-4e9f-a0b1-2c3d4e5f6a7b",
  "name": "Forked chat",
  "fork_from": {
    "conversation_id": "0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d",
    "item_id": "1c2d3e4f-5a6b-4c7d-8e9f-0a1b2c3d4e5f",
    "include_attachments": false
  }
}
```

### Update a conversation

A partial update: an omitted field stays, and `null` clears it. `settings` is patched per key, where a `null` value removes that key. Accepts `name`, `pinned`, `archived`, `group_id`, `current_item_id`, `settings`, `metadata`, and `if_version`.

```bash
curl http://127.0.0.1:7426/v1/conversations/0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{ "name": "Renamed chat", "pinned": true }'
```

Archive a chat by sending `archived: true`, and restore it with `archived: false`:

```bash
curl http://127.0.0.1:7426/v1/conversations/0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{ "archived": true }'
```

### Delete a conversation

Deletes the chat and its items for good. The `forks` query parameter decides what happens to its forks: `keep` (the default) hands each direct fork the deleted chat's own fork origin; `delete` removes the forks too. The answer lists every conversation that was removed in `deleted_ids`.

```bash
curl -X DELETE "http://127.0.0.1:7426/v1/conversations/0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d?forks=keep" \
  -H "Authorization: Bearer $PICO_API_KEY"
```

## Items

### List items

Returns every item on every branch, earliest first. The first release has no other listing, so the `branches=all` query parameter is required.

```bash
curl "http://127.0.0.1:7426/v1/conversations/0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d/items?branches=all" \
  -H "Authorization: Bearer $PICO_API_KEY"
```

### Add items

All items land, or none do. Each item needs `id`, `role`, `message_type`, `content` (one `input_text` or `output_text` part), and `timestamp_ms`; `parent_id` is required for every item except the root.

```bash
curl http://127.0.0.1:7426/v1/conversations/0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d/items \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "items": [
      {
        "id": "1c2d3e4f-5a6b-4c7d-8e9f-0a1b2c3d4e5f",
        "role": "user",
        "message_type": "text",
        "content": [{ "type": "input_text", "text": "Hello" }],
        "timestamp_ms": 1743180000000
      }
    ]
  }'
```

### Saved citations

Save [Responses citations](../openresponses-api.md#citations) in the assistant item's single `output_text` part. Standard clients can read and write its `annotations` array without an extension header. Offsets refer to the exact text stored in that part.

To preserve [search depth, web request counts and document locations](../openresponses-api.md#search-depth), send `X-Pico-Extensions: search-v1` on item reads and writes. Include `pico_search` alongside `content` on the assistant item. Keep `requested_depth` and the returned `results.documents` or `results.web` entries, including both for mixed answers. Without the header, the server ignores incoming `pico_search` and omits it from the response.

When combining several output parts into one item, adjust the annotation offsets for any preceding text. Set each detail's `output_index` and `content_index` to `0` and set `annotation_index` to its position in the saved array. The file ID must match the annotation. The server rejects invalid positions, unsafe URLs, and filenames containing paths.

Replacing `content` clears previous citations and search details unless the replacement supplies them. To clear just the search details, send `"pico_search": null` with the header. Saved citations are editable display data. They grant no access to documents and supply no evidence for a new answer.

### Edit an item

A partial edit. A new `parent_id` moves the item. An item's `id`, `role`, and `message_type` can't change; `content` and `timestamp_ms` can't be cleared.

Stored extras such as `highlights` follow the request: omit the field to keep the current value, send a new array to replace it, or send `null` to remove it.

### Delete an item

Without `cascade=true`, an item that has children is refused with `409 has_children`. The answer is the conversation (whose `current_item_id` may have moved) with `deleted_ids`.

```bash
curl -X DELETE "http://127.0.0.1:7426/v1/conversations/0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d/items/1c2d3e4f-5a6b-4c7d-8e9f-0a1b2c3d4e5f?cascade=true" \
  -H "Authorization: Bearer $PICO_API_KEY"
```

## Use a stored chat in a generation request

A client can give tools in a `POST /v1/chat/completions` or `POST /v1/responses` request the workspace of a saved chat. This lets files persist between turns and gives scheduled tasks a chat to post into. The client still supplies the model's input and saves items through the Conversations API.

Use the signed-in account's key. Send the chat ID in `X-Pico-Conversation-Id` and an existing item ID from that chat in `X-Pico-Item-Id`. Reuse that pair for an approval retry. Optionally send an IANA time zone in `X-Pico-Time-Zone` so tools can interpret local times.

For example, after creating the conversation and adding the item shown above, send this request to the configured default model.

```bash
curl --fail-with-body http://127.0.0.1:7426/v1/responses \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H 'X-Pico-Conversation-Id: 0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d' \
  -H 'X-Pico-Item-Id: 1c2d3e4f-5a6b-4c7d-8e9f-0a1b2c3d4e5f' \
  -H 'X-Pico-Time-Zone: America/Los_Angeles' \
  -H 'Content-Type: application/json' \
  -d '{"input":"Hello"}'
```

A named chat with no item header returns `400`. An unknown chat, a chat owned by another account, or an item outside that chat returns `404`. With accounts off, naming a chat returns `501`. When the conversation header is absent, Pico ignores the item and time zone headers.

## Groups

Groups organize chats in the sidebar. Create one with a client-made `id` and a `name`; rename it by posting a new `name` to its path; delete it to ungroup its chats (the chats stay).

```bash
curl http://127.0.0.1:7426/v1/conversation_groups \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "id": "2d3e4f5a-6b7c-4d8e-9f0a-1b2c3d4e5f6a",
    "name": "Work"
  }'
```

## Change events

`GET /v1/conversation_events` streams the caller's change notices as Server-Sent Events until the client hangs up or the server stops. A notice names *what* changed, never the data, so a client reloads what it shows whenever a stream opens — nothing is replayed. A keep-alive comment comes first and then every 15 seconds.

```bash
curl -N http://127.0.0.1:7426/v1/conversation_events \
  -H "Authorization: Bearer $PICO_API_KEY"
```

Each record's `event:` is one of `conversation.changed`, `conversation.deleted`, `group.changed`, or `group.deleted`, and its `data:` is one line of JSON:

```text
event: conversation.changed
data: {"origin_client_id":"window-1","conversation_id":"0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d","last_modified_ms":1743180000000,"version":2}
```

Every route that saves a change publishes to the account's open streams. To let a client skip the notices its own writes cause, send a window identifier in the `X-Pico-Client-Id` request header on write requests; the matching notice echoes it as `origin_client_id` (otherwise `null`).

## Sharing

An owner can share a saved chat read-only, with named accounts on the server, with a token link that needs no account, or both. Sharing is live: a reader always reads the owner's current chat, and revoking access takes effect at once. Every sharing response carries `Cache-Control: private, no-store`.

### Read a chat's sharing

`GET /v1/conversations/{conversation_id}/sharing` returns the people who may read the chat and who could be given access. Only the owner may call it.

```bash
curl http://127.0.0.1:7426/v1/conversations/0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d/sharing \
  -H "Authorization: Bearer $PICO_API_KEY"
```

```json
{
  "people": [
    { "id": "u_ada", "name": "Ada Lovelace", "email": "ada@example.com", "has_access": true }
  ],
  "link_token": "7f3c…",
  "links_allowed": true,
  "lan_url": "http://192.168.1.20:7426"
}
```

- `people` lists the human accounts, other than the owner and the built-in default account, that can be granted access. `has_access` says whether each one can read the chat now. When available, `email` helps distinguish people with the same name.
- `link_token` contains the current share token. The server omits this field when the chat has no link.
- `links_allowed` reflects the administrator's **Allow links to shared chats** setting. When it is `false`, an existing `link_token` opens nothing.
- `lan_url` gives the server’s base address on the local network. The server includes it when LAN access is enabled and it can determine the address, even if the chat has no link.

When `links_allowed` is `true` and `link_token` is present, Web Chat builds the reader’s link. For a chat shared from the server Mac, it uses `lan_url` when available. With Web Chat at the server root, the example above gives `http://192.168.1.20:7426/#/shared/7f3c…`. The example shortens the token for display.

### Set the readers and the link

`POST /v1/conversations/{conversation_id}/sharing` updates sharing. An omitted field is left as it is.

```bash
curl http://127.0.0.1:7426/v1/conversations/0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d/sharing \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{ "viewer_ids": ["u_ada"], "link": true }'
```

- `viewer_ids` replaces the whole set of accounts that may read the chat. Send `[]` to remove everyone.
- `link` turns the token link on or off. Turning it off, or replacing it, breaks the old token immediately.
- Requesting `link: true` while the administrator has turned links off answers `403 share_links_off`.

The response is the same object as the read above. People who gained or lost access, and the owner's other windows, are told through the [change-event stream](#change-events) so their lists update.

### List the caller's shared chats

`GET /v1/pico/shared_chats` returns the chats others share with the caller, without their messages, and a summary of who can read the caller's own chats.

```bash
curl http://127.0.0.1:7426/v1/pico/shared_chats \
  -H "Authorization: Bearer $PICO_API_KEY"
```

```json
{
  "data": [
    { "id": "…", "name": "Launch plan", "owner_name": "Ada Lovelace", "last_modified_ms": 1743180000000 }
  ],
  "shared_by_me": [
    { "id": "…", "people": [{ "id": "u_ada", "name": "Ada Lovelace" }], "has_link": true }
  ]
}
```

- `data` holds one [shared-chat summary](#the-shared-chat-object) per chat. The list omits `messages`.
- `shared_by_me` summarizes the caller's own shared chats. `has_link` is `true` only while links are allowed and a link is on. A chat with no readers and no live link is omitted.

### Read a shared chat

`GET /v1/pico/shared_chats/{conversation_id}` returns one chat shared with the caller, messages included. A chat the caller may not read answers `404`, like a missing one.

The route `GET /v1/pico/shared_chats/{conversation_id}/files/{file_id}/content` returns the bytes of a file shown in a visible message of that chat. A file not shown in a visible message answers `404`. These bytes carry `Cache-Control: private, no-store`, so a reader's browser is asked not to cache them, and once the share ends the server stops serving them. Revocation blocks later requests but cannot retract a copy a reader already downloaded.

### Read a chat by link

These routes work without an account, so each checks the token itself. They run only while user accounts are enabled **and** the administrator allows links; otherwise, and for any wrong or turned-off token, they answer the same `404` with the message `This link doesn't work anymore.`

Set `PICO_SHARE_TOKEN` to the full `link_token` value from the sharing response. Anyone with this token can read the shared chat while the link is active.

```bash
curl "http://127.0.0.1:7426/v1/pico/share_links/$PICO_SHARE_TOKEN"
```

- `GET /v1/pico/share_links/{token}` returns the [shared-chat object](#the-shared-chat-object) with its messages.
- `GET /v1/pico/share_links/{token}/events` streams `shared_chat.changed` Server-Sent events whenever the chat should be read again, and ends when the link is turned off. A link that already has too many live readers answers `429 too_many_readers`.
- `GET /v1/pico/share_links/{token}/files/{file_id}/content` returns a file shown in a visible message, with `Cache-Control: private, no-store`.

### The shared-chat object

A shared chat is assembled field by field, so nothing the owner adds to an item reaches a reader unless it is listed here.

```json
{
  "id": "0b9f3c2a-1d4e-4a6b-8c7d-2e1f0a9b8c7d",
  "name": "Launch plan",
  "owner_name": "Ada Lovelace",
  "last_modified_ms": 1743180000000,
  "messages": [
    {
      "id": "…",
      "role": "assistant",
      "text": "Here is the plan…",
      "timestamp_ms": 1743180000000,
      "annotations": [],
      "attachments": [],
      "files": [
        { "id": "…", "name": "diagram.png", "mime_type": "image/png", "bytes": 20480 }
      ]
    }
  ]
}
```

- The server omits `messages` from list responses. Reading one chat returns a `messages` array. A reply step that only called tools, with no visible text, no attachments, and no files, is dropped.
- `text`, `role`, and `timestamp_ms` come from the user and assistant messages. Private reasoning, raw tool output, and system or synthetic prompts are never included.
- `annotations` keeps only `url_citation` entries — web sources. A citation of the owner's documents is removed so a reader never learns a private filename.
- `attachments` keeps only the kinds a person attaches (`IMAGE`, `TEXT`, `PDF`, `AUDIO`, `VIDEO`, and `context`).
- `files` lists the files shown with a message; fetch each through the shared-chat or link file route above.

## Errors

Errors use OpenAI's envelope, `{"error": {"message", "type", "param", "code"}}`. A `stale_version` error also carries a top-level `current` with the record as it stands now.

| Status | `code` | Meaning |
| --- | --- | --- |
| `400` | `invalid_request` | Bad request shape or body |
| `400` | `invalid_id` | An `id` is not a lowercase UUID v4 |
| `400` | `unsupported_parameter` | Listing items without `branches=all` |
| `400` | `invalid_parent` | An item's `parent_id` is not a valid parent |
| `401` | `invalid_api_key` | Missing or invalid token |
| `403` | `permission_denied` | The account can't own chats (not a person) |
| `403` | `share_links_off` | A link was requested while the administrator has links to shared chats turned off |
| `404` | `not_found` | No such record for this account |
| `409` | `id_exists` | The `id` is already in use |
| `409` | `stale_version` | `if_version` did not match |
| `409` | `has_children` | Deleting an item with children without `cascade=true` |
| `429` | `too_many_readers` | A share link already has the maximum number of live readers |
| `501` | — | User accounts are off, so conversations aren't stored |

## Edge cases
- These routes are off unless user accounts are enabled; otherwise they answer `501`.
- Clients mint every `id`. There is no server-assigned ID to read back.
- `children_ids` is server-derived; sending it in an item is rejected.
- List responses always report `has_more: false`; the whole list is returned.
