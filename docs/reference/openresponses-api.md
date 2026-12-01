---
title: OpenResponses API
sidebar_position: 3
---

## Summary
Use `POST /v1/responses` to generate a response with OpenResponses output objects and stream events. Send prior messages and tool results in `input` when continuing a conversation.

## Endpoint
- `POST /v1/responses`

## Request fields

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `input` | string or array | Yes | Pass text or a list of input items. Message items accept text and [images](#image-input) |
| `instructions` | string | No | Replaces the server's default system prompt. Send an empty string to opt out of the default |
| `model` | string | No | Current build falls back to the configured default model if omitted |
| `stream` | boolean | No | `true` enables `text/event-stream` |
| `max_output_tokens` | integer | No | Maps to the server max-completion setting |
| `reasoning.effort` | string | No | `none` and `low` map to reasoning off |
| `tools` | array | No | Function tools are bridged into the Pico tool format. One `mcp` entry can opt into Pico's own tools — see [Pico tools over MCP](#pico-tools-over-mcp) |
| `tool_choice` | string or object | No | Defaults to `auto` when omitted |
| `max_tool_calls` | integer | No | Caps the tool-calling passes the model may take before it must answer. Minimum `1`; values above `32` are capped at `32`. Omit for the server default — see [Limit tool calls](#limit-tool-calls) |
| `temperature` | number | No | Generation uses `0.6` when omitted. Some response objects report `1` for an omitted value |
| `top_p` | number | No | Defaults to `1` |
| `frequency_penalty` | number | No | Defaults to `0` |
| `presence_penalty` | number | No | Defaults to `0` |

## Examples

### Non-streaming request

```bash
curl http://127.0.0.1:7426/v1/responses \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "input": "Explain LAN Mode in one paragraph."
  }'
```

Example response excerpt

```json
{
  "status": "completed",
  "model": "MODEL_NAME",
  "output": [
    {
      "type": "message",
      "status": "completed"
    }
  ],
  "usage": {
    "input_tokens": 12,
    "output_tokens": 24,
    "total_tokens": 36
  }
}
```

### Streaming request

```bash
curl -N http://127.0.0.1:7426/v1/responses \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "stream": true,
    "input": [
      {
        "role": "user",
        "content": [
          {"type": "input_text", "text": "Explain Bonjour discovery in one paragraph."}
        ]
      }
    ]
  }'
```

The stream uses `text/event-stream`. Each server-sent event names its type on the `event:` line and repeats it as the `type` field of the JSON on the `data:` line.

#### Stream events

| Event | Meaning |
| --- | --- |
| `response.created` | The response object was created; streaming has begun. |
| `response.in_progress` | Generation is running. |
| `response.output_item.added` / `.done` | An output item (a message, a reasoning item, or a function call) opened or closed. |
| `response.content_part.added` / `.done` | A content part within an output item opened or closed. |
| `response.output_text.delta` | A chunk of answer text. Concatenate the `delta` values to rebuild the answer. |
| `response.output_text.done` | The answer text for the current content part is complete. |
| `response.reasoning_text.delta` | A chunk of the model's reasoning (thinking), for models that emit it. |
| `response.reasoning_text.done` | The reasoning text is complete. |
| `response.function_call_arguments.delta` / `.done` | Streamed arguments for a function (tool) call. |
| `response.completed` | The response finished successfully. |
| `response.incomplete` | The response stopped before completing (for example, a token limit). |
| `response.failed` | The response ended in an error. |

:::note
**Reasoning events use the OpenAI event names.** Pico streams the model's reasoning as `response.reasoning_text.delta` and `response.reasoning_text.done`, matching the OpenAI Responses API. A client written for OpenAI that skips reasoning by event name sees it as reasoning rather than running it into the answer text. Reasoning is delivered in its own output item, separate from `response.output_text` events.
:::

## Image input

Use a vision-capable model and send an `input_image` content part in a user message. Its `image_url` accepts an image URL reachable by the server or a base64-encoded image data URL. Include an `input_text` part in the same message to ask a question about the image.

Replace `VISION_MODEL_NAME` with an available vision model and `IMAGE_URL` with the image URL or a data URL such as `data:image/png;base64,BASE64_BYTES`.

```bash
curl http://127.0.0.1:7426/v1/responses \
  -H "Content-Type: application/json" \
  -d '{
    "model": "VISION_MODEL_NAME",
    "input": [
      {
        "role": "user",
        "content": [
          {"type": "input_text", "text": "What is in this image?"},
          {"type": "input_image", "image_url": "IMAGE_URL"}
        ]
      }
    ]
  }'
```

## Pico tools over MCP

A Responses client can let the model use Pico AI Server's own tools — the built-in tools and any connected MCP servers' tools — by opting in. Without the opt-in, a Responses request is offered only tools that need no approval, and no tool items appear in the output.

### Opt in

Add one `mcp` entry to `tools` whose `server_label` is `pico`:

```json
{
  "type": "mcp",
  "server_label": "pico",
  "server_url": "http://127.0.0.1:7426/mcp",
  "require_approval": "always"
}
```

- `server_label` must be `pico`. The host in `server_url` is ignored. An `mcp` entry for any other server, or a second `pico` entry, is rejected with `400`.
- `allowed_tools` restricts which Pico tools the model may use. It is a list of tool names, or an object `{"tool_names": ["TOOL_NAME"], "read_only": true}`. Omit it to allow all enabled tools your role can use. Send `[]` to exclude Pico tools.
- `require_approval` controls which calls pause for your approval:

  | Value | Effect |
  | --- | --- |
  | omitted or `"always"` | Every call to a Pico tool pauses for approval |
  | `"never"` | No call pauses |
  | `{"never": {"tool_names": ["TOOL_NAME"]}}` | The named tools run without asking; the rest pause |
  | `{"always": {"tool_names": ["TOOL_NAME"]}}` | Only the named tools pause; the rest run |
  | `{..., "read_only": true}` | Matches tools from a trusted source that mark themselves read-only |

### Example

This streams a request that lets the model call Pico's tools without pausing for approval:

```bash
curl -N http://127.0.0.1:7426/v1/responses \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "stream": true,
    "input": "What Mac and chip am I running on?",
    "tools": [
      {
        "type": "mcp",
        "server_label": "pico",
        "server_url": "http://127.0.0.1:7426/mcp",
        "require_approval": "never"
      }
    ]
  }'
```

### Output items

With the opt-in, Pico reports what it does as Responses output items, each with matching stream events:

- `mcp_list_tools` — the tools Pico offers, each with `name`, `description`, `input_schema`, and, for trusted sources, `annotations`.
- `mcp_call` — one per tool Pico runs, with `name`, `arguments`, and `output` or `error`, and a `status` of `completed` or `failed`.
- `mcp_approval_request` — emitted for each Pico call waiting for your approval. The turn then ends with `status: "completed"`.

A client's own function tools are still reported as `function_call` items.

### Approve and resume

When a turn ends with `mcp_approval_request` items, send the conversation history back to continue it. For each request, add an `mcp_approval_response`:

```json
{ "type": "mcp_approval_response", "approval_request_id": "mcpr_…", "approve": true }
```

Add a `function_call_output` for each of your own `function_call` items from the same turn. Pico rechecks permission, runs each approved call, and reports it as an `mcp_call` carrying its `approval_request_id`. A declined call is not run; the model is told the user declined it.

A call you approve runs once. If you send its approval again while it is still running, Pico returns `409`; once it has finished, Pico returns the stored result instead of running the tool a second time.

### Errors specific to the opt-in

| Status | Cause |
| --- | --- |
| `400` | An `mcp` opt-in for a server other than `pico`, a second `pico` entry, an approval sent without the opt-in, an unanswered approval request, or an approval that refers to an earlier turn |
| `409` | An approval re-sent while its call is still running |

## Limit tool calls

`max_tool_calls` caps how many tool-calling passes the model may take while answering a single `/v1/responses` request. Use it to bound how long one request can hold the shared local model.

- **Omitted or `null`** — the server default applies: 10 tool-calling passes.
- **Minimum `1`.** A value below `1` is rejected with `400`. To answer without using any tools, send `tool_choice: "none"` instead.
- **Maximum `32`.** A larger value is capped at `32` rather than rejected. The response object echoes the value you sent, even when Pico capped it.
- **At the limit**, the model takes one final pass with tools disabled and returns an answer.

### Passes, not individual calls

`max_tool_calls` counts tool-calling *passes*, not individual tool calls. One pass in which the model calls several tools at once counts as a single pass, so a model that calls tools in parallel can make more individual calls than `max_tool_calls` — but never more passes. A pass that ends the turn, such as one waiting for a client function result or for your approval, does not count. A tool call that the parser rejects and the model then retries does count.

`max_tool_calls` applies only to `/v1/responses`. The [Chat Completions](chat/chat-api.md) and Ollama endpoints have no equivalent field.

### Example

This request lets the model call Pico's tools without pausing for approval, but allows at most three tool-calling passes before it must answer:

```bash
curl http://127.0.0.1:7426/v1/responses \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "input": "What Mac and chip am I running on, and how much memory is free?",
    "max_tool_calls": 3,
    "tools": [
      {
        "type": "mcp",
        "server_label": "pico",
        "server_url": "http://127.0.0.1:7426/mcp",
        "require_approval": "never"
      }
    ]
  }'
```

## Response notes

| Item | Current behavior |
| --- | --- |
| `tool_choice` omitted | Treated as `auto` |
| `tool_choice: "none"` | Disables both explicit tools and internal tools |
| `max_tool_calls` | Echoed back as the value you sent, including when Pico capped it at `32` |
| `usage` | Included in the non-streaming completed response |

## Errors

| Status | `error.code` | Notes |
| --- | --- | --- |
| `400` | `invalid_request_error` | Invalid request shape or empty input |
| `401` | `authentication_error` | Reserved for auth failures |
| `404` | `not_found` | Not found |
| `408` | `request_timeout` | Generation canceled or timed out |
| `409` | `conflict` | Conflict state |
| `500` | `server_error` | Internal failure |

Error body shape

```json
{
  "error": {
    "message": "message",
    "type": "api_error",
    "code": "invalid_request_error"
  }
}
```

## Edge cases
- If `model` is omitted, the current build falls back to the configured default model.
- Pico generates Responses results on demand. The retrieve, delete, cancel, and input-items routes under `/v1/responses/{response_id}` return `501 Not Implemented`.
- A request with no instructions receives the server's [default system prompt](../user-guide/getting-started/default-system-prompt.md), if the admin set one. A top-level `instructions` value or a `developer` input item replaces that default. Sending `instructions: ""` keeps an empty system message, which means no default.
