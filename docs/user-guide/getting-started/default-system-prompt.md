---
title: Default System Prompt
sidebar_position: 4
---

Pico AI Server can give every request that arrives without a system message one
admin-set system prompt. Use this page to set that default, understand which
requests receive it, and see how the browser chat uses it.

A system message (also called the system prompt or instructions) tells the model
how to behave before the conversation starts. The default lets you set that
behavior once, on the server, instead of relying on every client to send its own.

## Set the default

1. Open the native Pico AI Server app settings.
2. Open **Settings → Models** and, under **Responses**, choose **Edit…** on the **Instructions** row.
3. Edit the text.
   The shipped prompt asks Pico to lead with the answer and its main reason, then give supporting facts in order of importance. It also asks Pico to reply in the user's language.
4. To go back to the shipped text, click **Use Default**.
5. To send no default at all, clear the field and leave it empty.

The default is stored on the server and applies to new requests immediately. It
is the same text on every request, so it does not change per conversation or per
client.

## Which requests receive the default

The server applies one rule on every generation surface — Chat Completions,
Ollama `/api/chat`, and the Responses API:

- A request that brings **no system message** gets the admin default, placed
  ahead of the conversation.
- A request that brings **its own system message** keeps that message and does
  not get the default. The client's prompt replaces the default whole; the two
  are not merged.
- A request that brings an **empty system message** is treated as "no
  instructions." It gets neither the client prompt nor the default.

This lets a client opt out of the default by sending an empty system message,
and override it by sending its own.

### Chat Completions and Ollama `/api/chat`

Send a `system` role message to replace the default:

```bash
curl http://127.0.0.1:7426/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "messages": [
      {"role": "system", "content": "You are a terse assistant."},
      {"role": "user", "content": "Explain LAN sharing in one line."}
    ]
  }'
```

On this path only a `system` role message replaces the default. The request has
no separate top-level `system` field and no `developer` role, so use a `system`
message to override.

### Ollama `/api/generate`

Send a nonempty top-level `system` string to override the default. An omitted or empty string leaves the server default in effect. See [Generate API](../../reference/chat/generate-api.md).

### Responses API

On `POST /v1/responses`, either a top-level `instructions` value or a
`developer` input item replaces the default. Send `instructions: ""` to opt out
and receive no default.

## How the browser chat uses the default

The WebUI reads the current server default when a new chat starts:

- When **Custom instructions** in the WebUI settings are not set, a new chat
  copies the server default in as that chat's first system message.
- A later change to the server default reaches **new** chats only. Chats that
  already exist keep the instructions they started with.
- Turning on **Start new chats without instructions** in the WebUI settings
  makes new chats send an empty system message, so they get no server default.
- The **Custom instructions** field shows the server default as its placeholder,
  so you can see the text you would otherwise inherit.

## Verify it worked

Send a request with no system message and confirm the model follows the default
you set:

```bash
curl http://127.0.0.1:7426/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "messages": [
      {"role": "user", "content": "Who are you and how should you respond?"}
    ]
  }'
```

Then send the same request with an empty `system` message and confirm the model
no longer follows the default.

## Troubleshooting

- **Symptom:** A client that sends its own system prompt ignores the server
  default.
  **Cause:** A client system message replaces the default; they are not merged.
  **Fix:** This is expected. Remove the client's system message if you want the
  server default instead.
- **Symptom:** A request still gets the default even though you wanted none.
  **Cause:** Omitting the system message is not the same as sending an empty one.
  **Fix:** Send an empty system message (an empty `system` message, or
  `instructions: ""` on the Responses API) to opt out.
- **Symptom:** Editing the server default does not change an existing browser
  chat.
  **Cause:** The default is copied into a chat only when the chat is created.
  **Fix:** Start a new chat, or edit that chat's instructions directly.

## Next steps

- [Chat API](../../reference/chat/chat-api.md)
- [OpenResponses API](../../reference/openresponses-api.md)
- [Use the WebUI](../webui/use-the-webui.md)
