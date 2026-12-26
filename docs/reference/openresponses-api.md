---
title: OpenResponses API
sidebar_position: 3
---

## Summary
Use `POST /v1/responses` to generate a response with OpenResponses output objects and stream events. Send prior messages and tool results in `input` when continuing a conversation.

## Endpoint
- `POST /v1/responses`

A signed-in client can [attach a generation request to a stored chat](./conversations/conversations-api.md#use-a-stored-chat-in-a-generation-request) when tools need its workspace or a destination for a scheduled task.

## Request fields

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `input` | string or array | Yes | Pass text or a list of input items. Message items accept text and [images](#image-input) |
| `instructions` | string | No | Replaces the server's default system prompt. Send an empty string to opt out of the default |
| `model` | string | No | Falls back to the **Default model** set in **Settings → Models** if omitted. With no default set, the request returns `400` |
| `stream` | boolean | No | `true` enables `text/event-stream` |
| `pico_search_depth` | string | No | With the [Pico search extension](#search-depth), select `auto`, `quick`, or `thorough` for supported document and web searches |
| `pico_search_confirmation` | object | No | Return a [one-time search decision](#search-confirmation) for the original question |
| `max_output_tokens` | integer | No | Maps to the server max-completion setting |
| `reasoning.effort` | string | No | `none` and `low` map to reasoning off |
| `tools` | array | No | Function tools are bridged into the Pico tool format. One `mcp` entry can opt into Pico's own tools — see [Pico tools over MCP](#pico-tools-over-mcp). One `file_search` entry searches your uploaded [vector stores](#search-uploaded-files-file_search) |
| `tool_choice` | string or object | No | Defaults to `auto` when omitted |
| `max_tool_calls` | integer | No | Maximum tool-calling passes. The default is `10`, the minimum is `1`, and the effective limit is `32`. The response echoes the requested value. See [Limit tool calls](#limit-tool-calls) |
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
| `response.output_text.annotation.added` | A citation for the answer. Use `output_index`, `content_index`, and `annotation_index` to place `annotation` in the response. |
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

## Video input

Send video the same way, with an `input_video` content part whose `video_url` is a video URL reachable by the server or a base64-encoded data URL. Use a model that can read video; a model that cannot process the attachment fails the request rather than answering without it. The `video_url` can be a string, as below, or an object with a `url` field.

Replace `VIDEO_MODEL_NAME` with an available video-capable model and `VIDEO_URL` with the video URL or a data URL such as `data:video/mp4;base64,BASE64_BYTES`.

```bash
curl http://127.0.0.1:7426/v1/responses \
  -H "Content-Type: application/json" \
  -d '{
    "model": "VIDEO_MODEL_NAME",
    "input": [
      {
        "role": "user",
        "content": [
          {"type": "input_text", "text": "What happens in this video?"},
          {"type": "input_video", "video_url": "VIDEO_URL"}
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

## Search uploaded files (file_search)
A Responses request can search documents you uploaded through the [Files and Vector Stores API](./retrieval/files-and-vector-stores-api.md) by adding one hosted `file_search` tool. This path requires a signed-in account allowed to store documents.

```json
{ "type": "file_search", "vector_store_ids": ["vs_…"] }
```

- Send exactly one `file_search` tool, with one to eight of your own stores, and no other tools in the same request.
- `max_num_results` (1–50, default 8) and `ranking_options.score_threshold` (0–1) are allowed. Filters, custom rankers, and static chunking return `400`.
- With `tool_choice` set to `auto` (the default) or `required`, Pico runs one lookup on the last user question before generating. `tool_choice: "none"` skips it.
- The response includes a `file_search_call` output item, in both streaming and non-streaming form. Add `include: ["file_search_call.results"]` to receive the retrieved passages. When the model emits valid numbered references, the answer carries file citations.

Set `PICO_API_KEY` to the store owner’s API key. Replace `MODEL_NAME` with an installed chat model ID and `vs_…` with the ID of an indexed store.

```bash
curl --fail-with-body http://127.0.0.1:7426/v1/responses \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME",
    "input": "What is the project acceptance code?",
    "tools": [{"type": "file_search", "vector_store_ids": ["vs_…"]}],
    "include": ["file_search_call.results"]
  }'
```

## Citations

Every client can read OpenAI-compatible citations in `output[].content[].annotations` on an assistant message's `output_text` part. No extension header is required. Check all output items because tool calls and reasoning can precede the message.

The annotation types identify the source and its position in `text`. Positions count Unicode code points from zero in the original text, before rendering Markdown.

| Type | Fields | Meaning |
| --- | --- | --- |
| `file_citation` | `file_id`, `filename`, `index` | A document or uploaded file. `index` points to the start of the citation label. |
| `url_citation` | `url`, `title`, `start_index`, `end_index` | A link to a page returned by Pico's web search. The range includes the start and excludes the end. |

For example, this answer cites a document in a shared library.

```json
{
  "type": "output_text",
  "text": "The badge is violet. [Team/onboarding.txt]",
  "annotations": [
    {"type": "file_citation", "file_id": "file-syncrag-39078edf-77b4-42ab-ab17-e833970b7991", "filename": "onboarding.txt", "index": 21}
  ]
}
```

For `search_documents`, `file_id` identifies the file within the answer. It cannot download the document or authorize another search. For [uploaded files](#search-uploaded-files-file_search), the citation uses the Files API ID.

An empty array means Pico found no matching citations in the answer. A match identifies a source returned during that request. Check the source to judge whether it supports the claim. During streaming, use the final content part to reconcile any citations already received as events.

With [search depth](#search-depth) enabled for the web, Pico can issue labels such as `[W1]` for the model to cite. Link only the exact text span of a `url_citation` to its `url`. Each appearance can have its own annotation. Keep the original text unchanged in history so the offsets still match.

```json
{
  "type": "output_text",
  "text": "Read the guide [W1].",
  "annotations": [{
    "type": "url_citation",
    "url": "https://example.org/guide",
    "title": "Guide",
    "start_index": 15,
    "end_index": 19
  }]
}
```

Labels apply only to one answer. Leave unmatched labels and plain numbers such as `[1]` as text. Never infer a URL from the position of a result in the list.

## Search depth

Web Chat detects support automatically. Other clients can request the same controls on `POST /v1/responses`. Set `PICO_API_KEY` to a signed-in user's API key and check the server's capabilities.

```bash
curl --fail-with-body http://127.0.0.1:7426/props \
  -H "Authorization: Bearer $PICO_API_KEY"
```

Look for this entry in the response.

```json
{"pico_extensions":{"search":{"version":1,"sources":["documents","web"],"depths":["auto","quick","thorough"],"default_depth":"auto"}}}
```

If the entry is absent, omit the extension header and depth field. Check `sources` for each tool you offer. Some servers advertise only `documents`. A single preference covers `search_documents` for `documents` and `search_web` for `web`. Hosted `file_search` keeps its own behavior. The extension grants no tool permissions.

The following example uses the [sample onboarding file](../user-guide/documents/search-your-documents.md#try-it-now) and a tool-capable default model. It allows only `search_documents` to run and approves that read for this request.

```bash
curl --fail-with-body http://127.0.0.1:7426/v1/responses \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -H "X-Pico-Extensions: search-v1" \
  -d '{
    "input": "What color badge does onboarding.txt mention? Cite the file.",
    "pico_search_depth": "auto",
    "tool_choice": "required",
    "tools": [{
      "type": "mcp", "server_label": "pico", "server_url": "http://127.0.0.1:7426/mcp",
      "allowed_tools": ["search_documents"], "require_approval": "never"
    }]
  }'
```

With the OpenAI Python SDK, set `PICO_MODEL` to an installed chat model ID. Use `extra_headers` and `extra_body` for the Pico fields. Remove those two arguments to read standard annotations alone.

```python
import os
from openai import OpenAI

client = OpenAI(base_url="http://127.0.0.1:7426/v1", api_key=os.environ["PICO_API_KEY"])
answer = client.responses.create(
    model=os.environ["PICO_MODEL"],
    input="What color badge does onboarding.txt mention? Cite the file.",
    tools=[{
        "type": "mcp", "server_label": "pico", "server_url": "http://127.0.0.1:7426/mcp",
        "allowed_tools": ["search_documents"], "require_approval": "never",
    }],
    tool_choice="required",
    extra_headers={"X-Pico-Extensions": "search-v1"},
    extra_body={"pico_search_depth": "auto"},
)
for item in answer.output:
    if item.type == "message":
        for part in item.content:
            if part.type == "output_text":
                print(part.text, part.annotations)
print(getattr(answer, "pico_search", None))
```

To try public web search, first confirm that `sources` includes `web`. In either example, set `allowed_tools` to `["search_web"]` and change the input to `"Find the official Swift language guide and cite the link."` The example approves the lookup automatically. Web queries leave the Mac.

With `search-v1`, `auto` is the default. An unsupported depth returns `400`. Without the header, Pico ignores `pico_search_depth` and uses its configured search behavior.

| Depth | Documents | Web |
| --- | --- | --- |
| `auto` | Expand the first matches when the question or evidence calls for it. | Plan queries by topic. By default, check for corroboration on news and comparisons. |
| `quick` | Look up the closest passages. | Make one provider request and read up to two pages. Skip the corroboration pass. |
| `thorough` | Expand context and follow references when available. | Request a corroboration check even for ordinary lookups. |

For `auto` and `thorough`, native web searches share a budget of eight distinct page reads and up to seven TinySearch requests for one generation. Without a TinySearch key, Pico uses DuckDuckGo. It allows one initial query and at most one targeted follow-up after a successful lookup. Provider retries consume the same budget. HTTP redirects within a request count as part of that request.

When resuming an approval or client function, include the tool history. If Pico already ran `search_web` for that question, the continuation cannot make another native web lookup, even if the first one failed. A pending approval alone consumes no budget. A new user message starts a fresh budget.

After a successful document search, the response object includes `pico_search`. In a stream, read it on the terminal event's `response`. This example assumes the cited message is the third output item.

```json
{
  "pico_search": {
    "requested_depth": "auto",
    "results": {
      "documents": {
        "actual_depth": "quick",
        "can_deepen": true,
        "citation_details": [{
          "file_id": "file-syncrag-39078edf-77b4-42ab-ab17-e833970b7991",
          "output_index": 2, "content_index": 0, "annotation_index": 0
        }]
      }
    }
  }
}
```

- `actual_depth` reports the deepest completed operation. A scoped lookup, a tool limit, an image, or incomplete results can prevent expansion. In that case, `limited_by` can be `"source_limitation"`.
- `citation_details` can add `page` or `section`. Match each entry to `output[output_index].content[content_index].annotations[annotation_index]` and check `file_id`. See [saving citations in conversation items](./conversations/conversations-api.md#saved-citations).

A successful web lookup adds `results.web`. A mixed response can contain both source entries. Here a web-only request finished with room to expand.

```json
{
  "pico_search": {
    "requested_depth": "quick",
    "results": {
      "web": {
        "actual_depth": "quick",
        "can_deepen": true,
        "search_requests": 1,
        "page_requests": 2
      }
    }
  }
}
```

`search_requests` and `page_requests` count attempts during this response, including failures. An optional `limited_by` of `provider_limit` or `request_budget` means the provider cap or shared request budget constrained the search. Read URL citations from the answer's standard `annotations`.

Show **Search deeper** only on a finished answer when the source reports `can_deepen: true`. Retry the original question once with `thorough` and only that tool. Keep approvals and the chat preference unchanged. A thorough request that returned a quick result cannot trigger another retry.

For a mixed answer, retry only the document tool. Once private document evidence arrives, Pico blocks further native web lookups for that question. Clients that run tools themselves must keep document text, filenames and derived queries out of web requests.

### Combined document and web answers {#combined-answers}

When a new, signed-in Responses request negotiates `search-v1` and preapproves both `search_documents` and `search_web`, Pico plans the searches on the server instead of leaving each call to the model. It derives the queries from the latest question, validates the public query, retrieves public evidence before private evidence, and rechecks access before each call. The response reports the real tool calls, results, and annotations, and `pico_search.results` carries the `documents` entry, the `web` entry, or both. A request that runs the tools itself keeps the existing client loop.

If Pico cannot separate the public query from private details, it can ask for clarification before searching. If a required source is unavailable or access changes, Pico can report missing evidence or answer from documents alone. Pico drops compact citation labels it never issued. Check each cited source to see whether it supports the claim.

### Web search confirmation {#search-confirmation}

To offer a choice when Pico needs clarification, send `X-Pico-Extensions: search-v1, search-confirmation-v1` on both requests. This option keeps automatic searches enabled for questions Pico can separate. With `search-v1` alone, clients still receive the clarification as text.

This example preapproves both tools. A public query can reach an external search provider on the first request. Use a signed-in account with access to both tools and a tool-capable default model.

```bash
curl --fail-with-body http://127.0.0.1:7426/v1/responses \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -H "X-Pico-Extensions: search-v1, search-confirmation-v1" \
  -d '{
    "input": "Could the bike in my purchase receipt go on Eurostar as it is? See what their latest online policy says about assembled bicycles.",
    "pico_search_depth": "auto",
    "tools": [{
      "type": "mcp", "server_label": "pico", "server_url": "http://127.0.0.1:7426/mcp",
      "allowed_tools": ["search_documents", "search_web"], "require_approval": "never"
    }]
  }'
```

Offer the choice only if the completed response has a top-level `pico_search_confirmation` object. In a stream, check the `response` on `response.completed`. Never infer a decision from assistant text. An example response fragment follows.

```json
{
  "pico_search_confirmation": {
    "id": "3896da92-443c-45fc-84b0-4f3c5197eb1b",
    "expires_at": 1798108800,
    "suggested_query": "Eurostar policy on transporting assembled bicycles"
  }
}
```

Show `suggested_query` as editable text. Leave the field blank if Pico omits it. Wait for the user to choose. Repeat the original request with the same account, [stored chat](./conversations/conversations-api.md#use-a-stored-chat-in-a-generation-request) if any, model, input and depth. Keep both tools preapproved. Leave the clarification out of `input`.

For **Search and continue**, add the following field to the original body. Use the UUID from `pico_search_confirmation.id` and the text the user approved. With the OpenAI Python SDK, include this field alongside `pico_search_depth` in `extra_body`.

```json
{
  "pico_search_confirmation": {
    "id": "3896da92-443c-45fc-84b0-4f3c5197eb1b",
    "action": "search",
    "query": "Eurostar assembled bicycle policy"
  }
}
```

- `search` requires a single line of 1–180 UTF-8 bytes after trimming. Pico rejects the original question as the query, along with control characters, invisible formatting and some sensitive patterns such as email addresses. Have the user remove private details before approving. Pico sends the exact trimmed query for one **Quick** web lookup, reads up to two result pages and then searches documents at the requested depth.
- For **Documents only**, set `action` to `"documents_only"` and omit `query` entirely. Pico skips the web lookup.

Pico rechecks access to both tools before answering the original question. Confirmed turns report `can_deepen: false` for each source used. Keep the confirmation out of saved conversation items and later requests.

The ID works once, for up to 10 minutes. `expires_at` gives the deadline in Unix seconds. Restarting the server clears pending IDs. An invalid, expired or reused decision returns `400`, as does sending a decision without both extensions. Ask the user to regenerate the original reply to start again.

## Limit tool calls

`max_tool_calls` limits how many times Pico can run tools and return their results to the model in one request. Several parallel calls in one pass count once. Retrying a call the parser rejected also uses a pass. A turn that pauses for approval or a client function result ends that request.

- The minimum is `1`. A value below `1` is rejected with `400`. To turn tools
  off entirely, send `tool_choice: "none"` instead.
- Values above `32` are capped at `32`. The response still echoes the value you
  sent.
- When omitted or `null`, the server default applies (`10`).
- At the limit, a model that already has tool results gets one more pass with no
  tools offered and answers normally. If that final pass still writes a tool
  call, the turn ends without an answer.

For example, with a tool-capable default model and **System Info** enabled, this request gives Pico up to two tool-calling passes. Include the account key if sign-in is on.

```bash
curl --fail-with-body http://127.0.0.1:7426/v1/responses \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H 'Content-Type: application/json' \
  -d '{
    "input": "What chip is this Mac running?",
    "max_tool_calls": 2,
    "tools": [{
      "type": "mcp",
      "server_label": "pico",
      "server_url": "http://127.0.0.1:7426/mcp",
      "allowed_tools": ["system_info"],
      "require_approval": "never"
    }]
  }'
```

Only `/v1/responses` reads this field. Chat Completions and the Ollama endpoints
have no equivalent.

## Response notes

| Item | Current behavior |
| --- | --- |
| `tool_choice` omitted | Treated as `auto` |
| `tool_choice: "none"` | Disables both explicit tools and internal tools |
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
| `503` | `server_error` | Refused for lack of memory (`insufficient_memory`) or the chosen engine is temporarily unavailable; retry after a delay |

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
- If `model` is omitted, the request uses the **Default model** set in **Settings → Models**. If no default is set, or the default is no longer installed, the request returns `400`.
- Pico generates Responses results on demand. The retrieve, delete, cancel, and input-items routes under `/v1/responses/{response_id}` return `501 Not Implemented`.
- A request with no instructions receives the server's [default system prompt](../user-guide/getting-started/default-system-prompt.md), if the admin set one. A top-level `instructions` value or a `developer` input item replaces that default. Sending `instructions: ""` keeps an empty system message, which means no default.
