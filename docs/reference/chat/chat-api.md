---
title: Chat API
sidebar_position: 2
---

## Summary
Send chat requests through either the OpenAI-compatible or Ollama-compatible surface. The current build accepts text-only messages, content-part arrays with text, images, and video, plus Ollama-style `images` arrays on messages.

## Endpoints
- `POST /v1/chat/completions`
- `POST /api/chat`

To send a single prompt in Ollama's generate format, use the [Generate API](./generate-api.md).

## Request fields

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `messages` | array | Yes | Must contain at least one message |
| `model` | string | No | Current build falls back to the configured default model if omitted |
| `stream` | boolean | No | Omitted means non-streaming |
| `temperature` | number | No | Sampling temperature |
| `top_p` | number | No | Nucleus sampling |
| `top_k` | integer | No | Top-k sampling |
| `min_p` | number | No | Minimum probability filter |
| `frequency_penalty` | number | No | Frequency penalty |
| `presence_penalty` | number | No | Presence penalty |
| `repetition_penalty` | number | No | Repetition penalty |
| `repetition_context_size` | integer | No | Repetition window |
| `presence_context_size` | integer | No | Presence window |
| `frequency_context_size` | integer | No | Frequency window |
| `max_tokens` | integer | No | Deprecated alias for `max_completion_tokens` |
| `max_completion_tokens` | integer | No | Maximum completion tokens |
| `reasoning.effort` | string | No | OpenAI-style reasoning control |
| `chat_template_kwargs.enable_thinking` | boolean | No | vLLM-style reasoning control |
| `think` | boolean | No | Ollama-style reasoning control |
| `tools` | array | No | Function-style tool definitions |
| `options` | object | No | Ollama-compatible generation options |

## Message schema

### Roles

`system`, `user`, `assistant`, `tool`

### Content forms

| Form | Notes |
| --- | --- |
| string | Plain text message |
| array of content parts | Supports mixed text and media parts |

### Content part types

| Type | Notes |
| --- | --- |
| `text` | Text part |
| `input_text` | Text part |
| `output_text` | Text part |
| `image_url` | URL or `data:` URL |
| `input_image` | URL or `data:` URL |
| `video_url` | URL or `data:` URL |
| `input_video` | URL or `data:` URL |

## Reasoning
Pico AI Server supports OpenAI, vLLM, and Ollama ways of toggling reasoning.
The current precedence is:

1. `think`
2. `chat_template_kwargs.enable_thinking`
3. `reasoning.effort`

### OpenAI-compatible reasoning
Pico AI Server maps `reasoning.effort` to a binary on or off state.

| Value | Result |
| --- | --- |
| `low` | Reasoning off |
| `medium` | Reasoning on |
| `high` | Reasoning on |
| `on` | Reasoning on |
| `off` | Reasoning off |
| `none` | Reasoning off |

### vLLM-compatible reasoning
Set `chat_template_kwargs.enable_thinking` to `true` or `false`.

### Ollama-compatible reasoning
Set `think` to `true` or `false`.

### Reasoning output

When a model thinks before answering, Pico AI Server keeps that thinking in a separate field instead of mixing it into the reply text.

**OpenAI-compatible (`/v1/chat/completions`).** Thinking is returned in `reasoning_content`, never in `content`:

- Streaming: thinking arrives in `delta.reasoning_content`, and those chunks carry no `content`. The answer follows in `delta.content`.
- Non-streaming: thinking is in `message.reasoning_content`, and the answer is in `message.content`.
- A response with no thinking omits `reasoning_content`.

`reasoning_content` is the field name used by llama.cpp's server and DeepSeek, and the field Pico's bundled Web Chat reads.

**Ollama-compatible (`/api/chat`).** Thinking is returned in `message.thinking` (`/api/generate` uses a top-level `thinking` field; see the [Generate API](./generate-api.md)):

- Streaming: thinking arrives in `message.thinking` with an empty `content`, then the answer streams in `message.content`.
- Non-streaming: `message.thinking` holds the thinking, and is `""` when the model did not think.

Thinking is kept even when the model makes a tool call, because models often think before calling a tool.

## Examples

### OpenAI-compatible request

```bash
curl http://127.0.0.1:11434/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "messages": [
      {"role": "user", "content": "Say hello in one sentence."}
    ]
  }'
```

Example response

```json
{
  "id": "chatcmpl-12345",
  "object": "chat.completion",
  "created": 1743180000,
  "model": "MODEL_NAME",
  "choices": [
    {
      "index": 0,
      "message": {
        "role": "assistant",
        "content": "TEXT_FROM_MODEL"
      },
      "finish_reason": "stop"
    }
  ]
}
```

The current non-streaming OpenAI-compatible response does not include a `usage` block.

### OpenAI-compatible streaming

```bash
curl -N http://127.0.0.1:11434/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "stream": true,
    "messages": [
      {"role": "user", "content": "Count to three."}
    ]
  }'
```

The stream is Server-Sent Events. Chunks are prefixed with `data:` and the stream ends with:

```text
data: [DONE]
```

### Ollama-compatible request

```bash
curl http://127.0.0.1:11434/api/chat \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "messages": [
      {"role": "user", "content": "Say hello in one sentence."}
    ]
  }'
```

Example response

```json
{
  "model": "MODEL_NAME",
  "created_at": "2026-03-28T19:00:00Z",
  "message": {
    "role": "assistant",
    "content": "TEXT_FROM_MODEL",
    "thinking": ""
  },
  "done": true
}
```

Ollama-compatible streaming uses `application/x-ndjson`.

## Errors

| Status | OpenAI-compatible error type | Typical cause |
| --- | --- | --- |
| `400` | `invalid_request_error` | Empty `messages`, bad JSON, unsupported request shape |
| `404` | `not_found_error` | Model not found |
| `408` | `invalid_request_error` | Generation canceled |
| `409` | `invalid_request_error` | Model is incomplete |
| `500` | `server_error` | Internal failure |

Ollama-compatible errors use the simpler form:

```json
{"error":"message"}
```

## Server shutdown

When the server stops or restarts — from the menu extra's **Stop** button, from **Quit**, from a settings change that restarts it, or when the process receives `SIGTERM` or `SIGINT` (for example, a build launched from a terminal) — it stops accepting new requests and drains the ones already in flight.

In-flight requests, including active streaming completions, are given up to 10 seconds to finish before the server shuts down. A clean stop within that window lets a streaming response complete normally; any request still running after 10 seconds is terminated as the server closes.

## Edge cases
- If `model` is omitted, the current build falls back to the configured default model.
- If `stream` is omitted, the request is handled as non-streaming.
- Multiple system messages are merged before generation.
- A request with no system message receives the server's [default system prompt](../../user-guide/getting-started/default-system-prompt.md), if the admin set one. A `system` role message replaces that default; an empty `system` message means no instructions.
- The request model accepts `format`, but the current build does not give it a stable, documented effect.
- There is no public `/v1/chat` route. Use `/v1/chat/completions`.
