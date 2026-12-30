---
name: pico-server-openai-chat
description: "Build an OpenAI-compatible Chat Completions request to Pico AI Server. Handle messages, vision inputs, reasoning, function calling, and SSE streaming."
keywords:
  - POST /v1/chat/completions
  - ChatCompletion
  - reasoning_content
  - finish_reason
  - image_url
  - function tools
  - data DONE
---

# Call Chat Completions

- Use `POST /v1/chat/completions` with a `messages` array and a model ID from `GET /v1/models`. An omitted model uses the **Default model** set in **Settings → Models**; with no default set, the request returns `400`. Add a bearer API key when sign-in is required.
- A request refused for lack of memory returns `503` with error code `insufficient_memory`, and the server Mac posts a "Not enough memory" notice. A `503` can clear once apps quit or models unload, so retry after a short delay rather than treating it as a server bug.
- A system-role message supplies instructions for the request. Omit it to inherit Pico's default system prompt. An empty system message opts out. Use documented content parts and a vision-capable model for images or video.
- A streamed response uses Server-Sent Events. Accumulate answer text from `choices[].delta.content` and reasoning separately from `choices[].delta.reasoning_content`. A successful stream sends one terminal chunk with `finish_reason`, followed by `data: [DONE]`.
- For client-side function tools, run the function the client owns and send the result back as a tool message. Use the Responses MCP opt-in when you need Pico's interactive tool approvals.
- Treat each request as carrying its conversation history. Use the Conversations API when the client needs server-side chat storage.

[Chat API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/chat/chat-api.md) · [Default System Prompt](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/getting-started/default-system-prompt.md)
