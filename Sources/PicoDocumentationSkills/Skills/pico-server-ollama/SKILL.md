---
name: pico-server-ollama
description: "Use Pico AI Server as an Ollama-compatible backend. Choose /api/chat or /api/generate and interpret prompt fields, options, and newline-delimited JSON."
keywords:
  - Ollama client
  - POST /api/chat
  - POST /api/generate
  - repeat_last_n
  - num_predict
  - NDJSON
  - thinking
---

# Use the Ollama API

- Use `POST /api/chat` with `messages` for a conversation. Its omitted `stream` value means non-streaming. Use `POST /api/generate` with a nonempty `prompt` for a single completion. Generate streams by default.
- Both return newline-delimited JSON when streaming and end successful streams with `"done": true`. Chat places answer and reasoning in its message. Generate uses top-level `response` and optional `thinking` fields.
- Generate accepts a nonempty `system` override. Omit it or send an empty string to use the server default. Generate options include `num_ctx`, `num_predict`, `seed`, and `repeat_last_n`. Setting `repeat_last_n` to zero turns off repetition checking.
- Single-prompt Generate offers no tools. A legacy Generate request with `messages` and no `prompt` follows the Chat API contract.
- Use the server's actual address and port. Supply a bearer key when **Require Sign-In** is on.

[Generate API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/chat/generate-api.md) · [Chat API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/chat/chat-api.md)
