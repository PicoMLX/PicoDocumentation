---
title: Endpoint Summary
sidebar_position: 1
---

## Summary
Use this page to choose a Pico AI Server endpoint and check its authentication and compatibility requirements.

## Endpoint table

| Method | Path | Surface | Notes |
| --- | --- | --- | --- |
| `GET` | `/` | WebUI | Browser chat root URL |
| `HEAD` | `/` | Utility | Root health-style check |
| `GET` | `/hostname` | Utility | Returns the current host name |
| `GET` | `/ip` | Utility | Returns the current IP address or host name fallback |
| `GET` | `/v1/models` | OpenAI-compatible | Lists available models |
| `POST` | `/v1/chat/completions` | OpenAI-compatible | Chat Completions |
| `POST` | `/v1/responses` | OpenResponses | Public Responses entry point |
| `POST` | `/v1/embeddings` | OpenAI-compatible | [Text embeddings](./embeddings/embeddings-api.md) from an installed model |
| `GET` | `/api/tags` | Ollama-compatible | Lists available models |
| `GET` | `/api/download-status` | WebUI | Reports [first-model availability and transfers](#first-model-download-status) |
| `POST` | `/api/chat` | Ollama-compatible | Chat |
| `POST` | `/api/generate` | Ollama-compatible | Single-prompt completion, without tools |
| `GET` | `/api/version` | Ollama-compatible | Version route |
| `GET` | `/api/ps` | Ollama-compatible | Lists catalog models resident in the local MLX scheduler, with expiry times; check `/v1/models` for availability |
| `POST` | `/api/show` | Ollama-compatible | Model metadata |
| `POST` | `/api/embed` | Ollama-compatible | [Text embeddings](./embeddings/embeddings-api.md) from an installed model |
| `GET` | `/props` | llama.cpp-compatible | Reports the trained context length as `n_ctx` and [search capabilities](./openresponses-api.md#search-depth) under `pico_extensions` |
| `GET` | `/slots` | llama.cpp-compatible | Returns `501 Not Implemented` |
| `POST` | `/models/load` | Model lifecycle | Loads an installed model and prepares it for inference; it does not change the default model |
| `POST` | `/models/unload` | Model lifecycle | Releases a model |
| `POST` | `/models/context-length` | Model lifecycle | Sets or clears a catalog model's context length override |
| `GET`, `POST` | `/v1/conversations` | Conversations | List or create stored chats (user accounts only) |
| `GET`, `POST`, `DELETE` | `/v1/conversations/{id}` | Conversations | Retrieve, update, or delete a chat |
| `GET`, `POST` | `/v1/conversations/{id}/items` | Conversations | List or add items |
| `GET`, `POST`, `DELETE` | `/v1/conversations/{id}/items/{item_id}` | Conversations | Retrieve, edit, or delete an item |
| `GET`, `POST` | `/v1/conversation_groups` | Conversations | List or create sidebar groups |
| `POST`, `DELETE` | `/v1/conversation_groups/{id}` | Conversations | Rename or delete a group |
| `GET` | `/v1/conversation_events` | Conversations | Server-Sent change notices |
| `GET`, `POST` | `/v1/conversations/{id}/sharing` | Conversations | Read or set a chat's [readers and link](./conversations/conversations-api.md#sharing) (owner only) |
| `GET` | `/v1/pico/shared_chats` | Conversations | List [chats shared with the caller](./conversations/conversations-api.md#sharing), and `/{id}` to read one |
| `GET` | `/v1/pico/share_links/{token}` | Conversations | Read a [shared chat by link](./conversations/conversations-api.md#read-a-chat-by-link) without an account (with `/events`, `/files/{id}/content`) |
| `GET` | `/v1/scheduled_tasks` | Scheduled Tasks | Lists the caller's [scheduled tasks](./scheduled-tasks-api.md) (user accounts only) |
| `DELETE` | `/v1/scheduled_tasks/{id}` | Scheduled Tasks | Cancels one scheduled task (user accounts only) |
| `GET`, `POST` | `/v1/files` | Files | List or [upload files](./retrieval/files-and-vector-stores-api.md) (document-storage accounts only) |
| `GET`, `DELETE` | `/v1/files/{id}` | Files | Retrieve or delete a file; `/{id}/content` returns its bytes |
| `GET`, `POST` | `/v1/vector_stores` | Vector Stores | List or [create vector stores](./retrieval/files-and-vector-stores-api.md) (document-storage accounts only) |
| `GET`, `POST`, `DELETE` | `/v1/vector_stores/{id}` | Vector Stores | Retrieve, delete, or (with `/files`, `/search`) manage and search a store |
| `GET` | `/v1/pico/apps` | Pico | Lists [client app setup guides](#client-app-directory) for OpenAI-compatible apps |
| `GET` | `/v1/pico/me` | Pico | Returns the [current signed-in account](#current-account) profile, or `204` when no human account applies |
| `GET`, `POST` | `/v1/pico/recording_notice` | Pico | Reads or acknowledges the current [recording notice](#recording-notice) |
| `GET`, `POST`, `DELETE` | `/mcp` | MCP | [Streamable HTTP](#mcp) with stateless requests and legacy sessions |

## Not public yet

| Path | Current state |
| --- | --- |
| `/v1/responses/:response_id*` | Returns `501 Not Implemented`. Pico does not store Responses results |

## Example

```bash
curl http://127.0.0.1:7426/v1/models
```

A successful request returns a JSON object with a `data` array. When sign-in is required, include your account's API key as described under [Authentication](#authentication).

## First-model download status

Web Chat calls `GET /api/download-status` while waiting for its first chat model. The request takes no parameters. If sign-in is on, set `PICO_API_KEY` to the account's key. With sign-in off, omit the header.

```bash
curl --fail-with-body http://127.0.0.1:7426/api/download-status \
  -H "Authorization: Bearer $PICO_API_KEY"
```

Once a chat model is available, `has_chat_model` is `true` and `models` is empty. While waiting, each transfer entry includes `model_id`, `model_name`, and a `state` of `queued`, `downloading`, `cancelling`, `stopped`, or `error`. During a download, `progress` gives the fraction complete when known. A direct local connection can also return `can_open_settings: true` and an `open_settings_url` for the native Models settings.

## MCP

Connect a Streamable HTTP client to `http://127.0.0.1:7426/mcp`. Clients using stateless MCP send each request independently without a session ID. Clients that establish a legacy session send the returned `Mcp-Session-Id` on subsequent requests and can close the session with `DELETE /mcp`.

Requests use the signed-in account's identity or the built-in user when sign-in isn't required. Signed-in accounts see enabled tools that their role permits. See [Share tools with connected apps](../user-guide/enable-built-in-tools.md#share-tools-with-connected-apps) for shared skills.

### Live tool-list updates

Pico's MCP server advertises the `tools.listChanged` capability. Each caller sees only the tools their account and role permit, and Pico notifies a connected client when that set changes — for example after an admin enables or disables a tool, edits a connector, or changes the caller's permissions. The notification is a payload-free `notifications/tools/list_changed`; it carries no tool definitions, so fetch `tools/list` again to read the updated set.

Pico pushes the notification only over a stream the client has opened:

- A **legacy session** receives it on the Server-Sent Events stream of its `GET /mcp` request. A `GET` opened after a change still catches up, because Pico compares the caller's last listing against the current one.
- A **stateless client** receives it after opening a subscription with `subscriptions/listen` and `notifications.toolsListChanged`. The stateless notification carries a subscription identifier.

A stateless client that sends each request independently without opening such a stream still sees `listChanged: true` at `initialize`, but receives no push; it should re-list tools when it needs the current set. Pico uses the official Model Context Protocol Swift SDK 1.0.0.

## Client app directory

`GET /v1/pico/apps` returns setup guides for OpenAI-compatible clients and MCP connectors. Pico Web Chat uses it to build the searchable list under **Settings → Apps**, and any client can read the same directory. The request takes no parameters and uses the normal Pico API credentials. When sign-in is required, send an API key; when it isn't, call it without one.

```bash
curl http://127.0.0.1:7426/v1/pico/apps \
  -H "Authorization: Bearer $PICO_API_KEY"
```

The response lists one guide per supported app. This example shows only the Raycast entry. The server omits optional fields when they have no value.

```json
{
  "accounts": true,
  "apps": [
    {
      "name": "Raycast",
      "instructions": "In Raycast Pro, open Settings → AI → Models & Providers → Reveal Providers Config. Merge this entry into providers.yaml.",
      "configuration": "providers:\n  - id: pico\n    name: Pico\n    base_url: \"__PICO_URL__\"\n    api_keys:\n      pico:\n    models:\n      - id: \"__PICO_MODEL__\"\n        name: \"__PICO_MODEL__\"",
      "key_hint": "Save the file, then click Add API Key beside Pico in Raycast and paste your own key."
    }
  ]
}
```

| Field | Type | Meaning |
| --- | --- | --- |
| `accounts` | boolean | Whether the request authenticated as a human account. When `true`, the guides reference a per-person API key; when `false`, they describe a local, keyless setup |
| `apps` | array | One guide per supported client app |
| `apps[].name` | string | The app's display name |
| `apps[].instructions` | string | Where to paste the configuration in that app |
| `apps[].note` | optional string | An extra tip for that app, when one applies |
| `apps[].configuration` | optional string | A configuration snippet for apps that accept one |
| `apps[].key_hint` | optional string | How to configure the key or environment variable for this app |
| `apps[].endpoint` | optional string | MCP connector address, such as `http://127.0.0.1:4747/mcp` for Fil |

The directory covers OpenCode, Hermes Agent, OpenClaw, AnythingLLM, Cline, Zed, Raycast, and Obsidian Copilot, plus a generic **Other OpenAI-compatible app** entry.

Fil connects in the other direction. Pico Server calls Fil over MCP using a key you create in Fil. The Fil guide includes `endpoint` and omits `configuration` and `key_hint`.

A `configuration` snippet uses the placeholders `__PICO_URL__` and `__PICO_MODEL__`. Web Chat replaces them with the server's address and the selected model before showing the guide; a direct caller substitutes its own base URL and model ID. A snippet never contains your API key: at most it references an environment variable such as `PICO_API_KEY`, so a configuration is safe to copy, share, or check into a file. Responses set `Cache-Control: no-store`.

## Current account

`GET /v1/pico/me` returns the profile of the account that authenticated the request, so a client can show who is signed in and whether that account may save documents. It uses the normal Pico API credentials, takes no parameters, and has no account selector: the server reports only the one account the request authenticated as.

```bash
curl http://127.0.0.1:7426/v1/pico/me \
  -H "Authorization: Bearer $PICO_API_KEY"
```

A signed-in human account returns `200` with a JSON body:

```json
{
  "display_name": "Alex Morgan",
  "role": "admin",
  "capabilities": { "save_to_my_documents": true }
}
```

| Field | Type | Meaning |
| --- | --- | --- |
| `display_name` | string | The account's human display name |
| `role` | string | `admin` or `member` |
| `capabilities.save_to_my_documents` | boolean | Whether this account is eligible to save files to its own documents. Check `/props` for the supported file extensions |

Responses set `Cache-Control: no-store`. The eligibility in `capabilities` describes the account only; each operation still enforces authorization independently.

The endpoint returns `204 No Content` when accounts are disabled or the request has no human profile — the built-in owner that serves requests while sign-in isn't required is never reported as the viewer. With accounts enabled, invalid or disabled credentials return `401` as on any other API route. A server too old to implement the route returns `404`.

Treat any non-`200` as "no verified identity": show a generic Settings control rather than a specific account. Clear a previously shown profile the moment the credentials or the server change, discard a response that arrives late, and never place credentials in the URL.

## Recording notice

`GET /v1/pico/recording_notice` returns the current recording policy as JSON. Include an API key when sign-in is required.

```bash
curl http://127.0.0.1:7426/v1/pico/recording_notice
```

| Field | Type | Meaning |
| --- | --- | --- |
| `version` | integer | The notice version. It increases when the server starts recording more information |
| `mode` | string | `full` records request metadata, account, and IP address. `without_accounts` records request metadata without account or IP address. `off` disables request history |
| `request_days`, `identity_days`, `log_days` | integers | Retention periods in days for request history, identifying fields, and logs |
| `text` | string | Notice text generated from the server settings |
| `privacy_policy_url` | string or null | The configured privacy policy URL, if any |
| `acknowledged` | boolean or null | Whether the signed-in account dismissed this version. When sign-in is off, the value is `null` and the client remembers the dismissal locally |

To save an account's acknowledgment across devices, send `POST /v1/pico/recording_notice` with a JSON body containing the `version` returned by GET. A valid request returns `204 No Content`. An unknown notice version returns `400`.

## Errors

| Status | Meaning | Notes |
| --- | --- | --- |
| `400` | Invalid request | Used for bad JSON, empty chat messages, and other request-shape problems |
| `404` | Not found | Used for missing models on most request paths |
| `408` | Request timeout | Used when generation is canceled |
| `409` | Conflict | Used for incomplete model states on some paths |
| `500` | Server error | Used for internal failures and some incomplete compatibility handlers |
| `503` | Service unavailable | The request was refused for lack of memory (error code `insufficient_memory`) or the chosen engine is temporarily unavailable. The request can succeed later, once apps quit or models unload — retry after a delay |

## Authentication
The current build attaches auth middleware that keys off whether sign-in is required (**Settings → Server → Allow access for**):

- When sign-in isn't required, inference requests and MCP requests can run without an API key. The [Conversations API](./conversations/conversations-api.md) requires accounts to be enabled.
- When sign-in is required, send a valid `Authorization: Bearer <api-key>` or `X-API-Key: <api-key>` header on API requests. A missing or invalid token returns `401`. If you send both headers, Pico uses `Authorization`.
- The web chat page and its static assets, `HEAD /`, and `OPTIONS` preflight are exempt from API key authentication. API routes, including `/api/download-status`, require authentication even when their path ends in a static extension such as `.json`. Cluster model-file transfers use a separate transfer token. The [dashboard](../user-guide/webui/view-the-dashboard.md) has its own access rules.

## Edge cases
- `GET /api/chat/completions` exists, but it is an internal helper that returns an empty `200` JSON body. Do not use it as the public Chat Completions route.
- Pico checks the `Host` on browser and SDK requests separately from the API key. Use this Mac's hostname, Bonjour name, IP address, a loopback address, or a name under `.internal` such as `host.docker.internal`. Requests with an unrecognized host get `421`.
- If a request includes an `Origin` header, Pico expects one of this Mac's names and the request's port. A local browser page can also call Pico over loopback from a different loopback port. Other origins get `403` unless **Allow cross-origin requests (CORS)** is on. The host check still applies with CORS enabled.
- `Web Chat` is in the **Server** settings pane. When it is off, the server returns `404` for unmatched `GET`/`HEAD` requests to the root WebUI; API routes, the `HEAD /` reachability probe, and the dashboard stay reachable. The setting takes effect without a server restart.
- The server does not return `429` when busy, and does not return `503` for load alone: concurrent requests are queued and served as capacity frees up (see [Concurrency and Throughput](./concurrency-and-throughput.md)). A `503` instead signals a refusal that a retry can clear, such as a memory refusal (`insufficient_memory`). When Pico refuses a request for lack of memory, the server Mac also posts a "Not enough memory" notification that says how much memory to free.
