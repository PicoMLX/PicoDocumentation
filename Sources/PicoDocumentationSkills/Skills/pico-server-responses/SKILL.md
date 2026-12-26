---
name: pico-server-responses
description: "Use Pico AI Server's OpenResponses endpoint. Send text, image, and video items, handle reasoning events, and continue turns with function or MCP approval results."
keywords:
  - POST /v1/responses
  - input_image
  - input_video
  - reasoning_text.delta
  - mcp_approval_request
  - mcp_approval_response
  - server_label
  - OpenAI Responses
  - file_search
  - citation annotations
  - pico_search_depth
  - pico_search_confirmation
---

# Call the Responses API

- Read `file_citation` and `url_citation` from `annotations` on assistant `output_text` parts. In a stream, use `response.output_text.annotation.added` and reconcile with the final part. A SyncRAG file ID identifies a source for display within that answer. It grants no file access.
- Check `GET /props` for `pico_extensions.search` version 1 and the advertised `sources`. Send `X-Pico-Extensions: search-v1` and `pico_search_depth` (`auto`, `quick`, or `thorough`) for authorized searches. Standard citations need no header.
- Read `pico_search.results.documents` and `pico_search.results.web` when present. Both report actual depth and retry eligibility. Documents can include citation details. Web results include provider and page request counts and can report a limit. Retry once only if `can_deepen` is true. Keep document evidence out of web queries.
- With a signed-in account, `search-v1` and both `search_documents` and `search_web` preapproved, Pico can plan a combined answer. It retrieves public evidence before documents and rechecks access each time. A client that runs the tools itself keeps its existing loop.
- For an editable web query when clarification is needed, send `X-Pico-Extensions: search-v1, search-confirmation-v1`. Act only on top-level `pico_search_confirmation` in a completed response. Show the optional `suggested_query` for review. Wait for a user decision.
- Repeat the original request with both extensions and add `pico_search_confirmation` containing its `id`, `action: "search"` and the exact approved `query` (1–180 UTF-8 bytes), or `action: "documents_only"` and no query. The first makes one Quick web lookup before documents. The second skips web search. Never save or replay the decision. IDs work once, for up to 10 minutes or until a server restart.
- For web citations, link the exact span of each `url_citation` to its URL. A label such as `[W1]` applies to that answer only. Keep the original text for history and leave unannotated numbers as text.

- Use `POST /v1/responses` with a string or list of input items. To send an image, include an `input_image` content part with `image_url` set to a reachable image URL or a data URL, and use a vision-capable model. To send video, include an `input_video` content part with `video_url` set to a reachable video URL or a data URL (or an object with a `url` field), and use a model that can read video.
- Set top-level `instructions` to override the server default. An empty string opts out. With `stream: true`, keep `response.output_text` and `response.reasoning_text` events separate.
- Include earlier input and relevant output items when continuing a conversation. Routes that retrieve, delete, or cancel a stored response return 501.
- Use `max_tool_calls` to bound the number of tool-calling passes in one request. The default is 10. Values below 1 return 400 and values above 32 use a limit of 32. Several calls can run in one pass.
- To opt into Pico tools and approval events, add one MCP tool entry with `server_label` set to `pico`. Limit it with `allowed_tools` when the client only needs particular tools.
- To resume a turn that returned `mcp_approval_request`, include its request ID and the user's actual decision in an `mcp_approval_response` item. Supply `function_call_output` for completed client-side functions from that turn.
- To search uploaded documents, add one `file_search` tool with `vector_store_ids` (1–8 of your own stores) and no other tools. Pico runs one lookup on the last user question; add `include: ["file_search_call.results"]` to receive the passages. See the `pico-server-retrieval` topic.

[OpenResponses API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/openresponses-api.md)
