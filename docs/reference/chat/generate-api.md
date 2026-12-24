---
title: Generate API
sidebar_position: 3
---

## Summary
`POST /api/generate` answers a single prompt in Ollama's generate format. The answer arrives in `response`, and the model's thinking, when it thinks, arrives separately in `thinking`. Use this route with Ollama clients that call `generate`. For conversations, tools, or OpenAI-style requests, use the [Chat API](./chat-api.md).

## Endpoint
- `POST /api/generate`

## Request fields
The request body is a JSON object with these fields:

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `prompt` | string | Yes | Must not be empty |
| `model` | string | No | Falls back to the **Default model** set in **Settings → Models** if omitted. With no default set, the request returns `400` |
| `system` | string | No | A nonempty value replaces the server's default system prompt. Omit it or send an empty string to use the server default |
| `images` | array of strings | No | Base64-encoded images, for models that accept images |
| `think` | boolean | No | Turns the model's thinking on or off |
| `stream` | boolean | No | Omitted means streaming, as in Ollama |
| `options` | object | No | Ollama generation options, described below |

### Options
Pico AI Server applies these keys from `options`:

| Key | Effect |
| --- | --- |
| `temperature` | Sampling temperature |
| `top_p` | Nucleus sampling |
| `top_k` | Top-k sampling |
| `min_p` | Minimum probability filter |
| `repeat_penalty` | Repetition penalty |
| `repeat_last_n` | Repetition window. Zero turns the repetition penalty off. A negative value uses the default |
| `num_predict` | Maximum tokens to generate. Zero or a negative value uses the default |
| `num_ctx` | Context window length |
| `seed` | Sampling seed. A negative value is ignored |

Other keys, such as `stop` and `mirostat`, are accepted but have no effect.

### Unsupported fields
Pico AI Server can't answer these Ollama features as asked, so a request that uses one gets a `400` error instead of a different answer:

- a non-empty `suffix` (fill-in-the-middle)
- `"raw": true`
- a non-empty `template`

The `format`, `keep_alive`, and `context` fields are accepted but have no effect.

## Response fields
A non-streaming request gets one JSON object. A streaming request gets newline-delimited JSON (`application/x-ndjson`), one object per line, and the last object has `"done": true`.

| Field | Type | Notes |
| --- | --- | --- |
| `model` | string | The model that answered |
| `created_at` | string | ISO 8601 time |
| `response` | string | The answer. While streaming, each line carries the next piece |
| `thinking` | string | The model's thinking, present only when it thinks. While streaming, thinking lines have an empty `response` |
| `done` | boolean | `true` on the final object |
| `done_reason` | string | `stop`, or `length` when the token limit ended the answer. Final object only |
| `total_duration` | integer | Nanoseconds. Final object only |
| `prompt_eval_count` | integer | Prompt tokens processed. Final object only |
| `prompt_eval_duration` | integer | Nanoseconds. Final object only |
| `eval_count` | integer | Tokens generated. Final object only |
| `eval_duration` | integer | Nanoseconds. Final object only |

The response does not include `load_duration` or `context`.

## Examples

### Non-streaming request

```bash
curl http://127.0.0.1:7426/api/generate \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "prompt": "Say hello in one sentence.",
    "stream": false
  }'
```

Replace `MODEL_NAME` with a model from `GET /api/tags`.

Example response

```json
{
  "model": "MODEL_NAME",
  "created_at": "2026-12-01T19:00:00Z",
  "response": "TEXT_FROM_MODEL",
  "done": true,
  "done_reason": "stop",
  "total_duration": 812000000,
  "prompt_eval_count": 14,
  "prompt_eval_duration": 95000000,
  "eval_count": 9,
  "eval_duration": 717000000
}
```

### Streaming request

```bash
curl -N http://127.0.0.1:7426/api/generate \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "prompt": "Count to three."
  }'
```

Example output

```text
{"model":"MODEL_NAME","created_at":"2026-12-01T19:00:00Z","response":"One","done":false}
{"model":"MODEL_NAME","created_at":"2026-12-01T19:00:00Z","response":", two, three.","done":false}
{"model":"MODEL_NAME","created_at":"2026-12-01T19:00:01Z","response":"","done":true,"done_reason":"stop","total_duration":655000000,"prompt_eval_count":11,"prompt_eval_duration":80000000,"eval_count":7,"eval_duration":575000000}
```

### Python with the Ollama library

```python
from ollama import Client

client = Client(host="http://127.0.0.1:7426")
result = client.generate(model="MODEL_NAME", prompt="Say hello in one sentence.")
print(result.response)
```

## Errors

| Status | Typical cause |
| --- | --- |
| `400` | Missing or empty `prompt`, bad JSON, or an unsupported field |
| `404` | Model not found |
| `408` | Generation canceled |
| `409` | Model is incomplete |
| `500` | Internal failure |
| `503` | Refused for lack of memory (`insufficient_memory`) or the chosen engine is temporarily unavailable; retry after a delay |

Errors use the Ollama form:

```json
{"error":"message"}
```

## Edge cases
- The single-prompt request offers no tools. Use `/api/chat` or `/v1/responses` when the model needs tools.
- If `stream` is omitted, the answer streams. `/api/chat` in Pico AI Server handles an omitted `stream` as non-streaming.
- For compatibility with earlier Pico AI Server versions, a request with a chat `messages` array and no `prompt` follows the `/api/chat` contract. Send `prompt` to receive the generate response documented here.
