---
title: Concurrency and Throughput
sidebar_position: 4
description: How Pico AI Server handles simultaneous requests from multiple clients, including automatic batching, queuing behavior, and shared vision-model residency.
---

## Summary
Pico AI Server is a multi-user server: several clients can call it at the same time. This page describes the built-in MLX engine's batching and queuing behavior for chat, completion, and Responses requests.

## Concurrent requests
You can send multiple requests at once. When they target a compatible model, Pico AI Server serves them together in a single batched decoding pass instead of running them strictly one after another. Batching is automatic: there is no setting to turn it on, and no per-request field controls it.

A compatible vision model can also batch image requests. Requests carrying video or audio, and models that lack batched decoding support, use the single-stream path.

### Try it now

Send three requests in parallel and confirm each one returns its own HTTP status:

```bash
for i in 1 2 3; do
  curl -sS -o /dev/null -w "request $i: HTTP %{http_code}\n" \
    http://127.0.0.1:7426/v1/chat/completions \
    -H "Authorization: Bearer ${PICO_API_KEY}" \
    -H "Content-Type: application/json" \
    -d '{
      "model": "MODEL_NAME",
      "messages": [{"role": "user", "content": "Say hello in one sentence."}]
    }' &
done
wait
```

Set `PICO_API_KEY` to your account key and replace `MODEL_NAME` with an installed chat model from `GET /v1/models`. With sign-in off, omit the authorization header. Each request runs concurrently and prints its own status line (the order varies):

```text
request 1: HTTP 200
request 2: HTTP 200
request 3: HTTP 200
```

A non-`200` code, or a `curl` error in place of a status line, marks a request that did not succeed. `-sS` keeps error messages visible while hiding the progress meter, and `-o /dev/null` discards the response body so only the status lines remain.

## Queuing and backpressure
When more work arrives than the server can decode at once, extra requests wait in a queue and start as capacity frees up. The server does not shed load with a rate-limit response: there is no `429 Too Many Requests`, and no `503 Service Unavailable` for load alone. A saturated server shows up as higher latency, not as an error. (A `503` does signal a different, retryable condition — a memory refusal — described below.)

Design clients accordingly:

- Use a generous request timeout. A queued request can wait behind others before it starts producing tokens.
- Prefer streaming for long generations, so you receive tokens as soon as your request begins decoding. The streaming format differs by endpoint: see the [Chat API](./chat/chat-api.md) page for Chat Completions and Ollama, or the [OpenResponses API](./openresponses-api.md) page for `/v1/responses`.
- Do not treat a slow response as a failure to retry right away. An aggressive retry adds more work to the same queue.

If you cancel a non-streaming generation, the server returns `408 Request Timeout`. A request that Pico can't admit for lack of memory — for example, one whose prompt won't fit in the memory left after other requests' reservations — is refused with `503 Service Unavailable` and the error code `insufficient_memory`, not `500`. On a streaming request, which has already returned `200`, that refusal arrives as an error in the stream. The server Mac also posts a "Not enough memory" notification that says how much to free. Because memory frees up as apps quit or models unload, the request can succeed on a retry.

## Vision models and memory
When you use a vision-capable model, Pico AI Server reuses that loaded copy for text-only requests instead of loading a separate text model, which keeps memory use lower on a shared server.

A request that carries an image or video still needs a vision-capable model. If the selected model cannot act as one, the request fails rather than silently answering without the media. See the [Chat API](./chat/chat-api.md) page for the media content-part forms.

## Edge cases
- Batching and queuing are engine behaviors, not request parameters. No field in a request enables, disables, or reserves a batch slot.
- Concurrency is shared across all clients. One client sending many parallel requests competes with every other client for the same decoding capacity.
- Live active and queued request counts appear in the menu-bar panel and the performance dashboard (`/dashboard/`). The inference endpoints don't report them.

## Troubleshooting

- **Symptom:** Parallel requests take far longer than the same request sent on its own, or appear to hang.
  **Likely cause:** The server is at capacity and is queuing your requests; each starts only as earlier work finishes. This is backpressure, not a failure — no error is returned.
  **Fix:** Raise the client timeout, send fewer requests at once, or stream so you receive tokens as soon as your request begins decoding.
  **Verify:** Send a single request in isolation. If it returns promptly, the earlier delay was queuing rather than a server problem.

## Next steps

- [Chat API](./chat/chat-api.md) — request fields, streaming, and media content-part forms.
- [OpenResponses API](./openresponses-api.md) — the `/v1/responses` contract, including its streaming lifecycle events.
- [Endpoint Summary](./endpoint-summary.md) — the full HTTP surface and status codes.
