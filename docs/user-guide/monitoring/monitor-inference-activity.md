---
title: Monitor Inference Activity
sidebar_position: 1
description: Read the menu extra's Inference section to see which models are resident, whether they are batching or running single stream, and live per-request throughput.
---

Pico AI Server's menu extra shows a live **Inference** section so you can see what the engine is doing right now — which models are loaded, how requests are being scheduled, and how fast each one is generating. This is the quickest way to confirm the server is serving traffic and to spot when requests are queuing up.

Open the menu extra from the menu bar while the server is running. The Inference section updates on its own about every two seconds; you do not need to reload anything.

## When the section appears

The Inference section is shown whenever a model is **resident** (loaded in memory). If no model is loaded, there is nothing to report and the section stays empty.

When a model is resident but not currently handling any requests, the section shows a quiet line:

> Idle — no active requests

That line means the model is ready and waiting, not that anything is wrong.

## Reading a model block

Inference is grouped **by model**. Each model with active or queued requests gets its own block.

- **Status dot** — a small indicator that the model is resident and active.
- **Model name** — the model the block refers to.
- **Engine and mode summary** — the MLX backend serving the model, then how its requests are being scheduled right now (see below).

Under the block, active requests running in a batch can have individual stat lines.

### Engine and mode summary: batched vs. single stream

Each active model row leads with the MLX backend the scheduler reports for it, then the mode summary, joined by `·`:

- **`MLX LLM`** — the model is served as a text (language) model.
- **`MLX VLM`** — the model is served as a vision model.

After the engine name, the mode summary tells you how this model handles concurrent requests:

- **`MLX LLM · Batched 3/32 · 2 queued`** — the model can batch requests. Three requests are active, the batch has 32 slots, and two requests are waiting to start. The counts include requests using the model's single-stream path.
- **`MLX VLM · Single stream`** — the model runs one request at a time. Additional requests wait until the current one finishes.

Batching depends on the model's architecture and the request. Compatible vision models can batch text and image requests. Video requests use a single stream. Use the live summary to check both which engine is serving a loaded model and how Pico is scheduling its requests.

### Per-request stats

An active request running in a batch can show this stat line.

> 1200 prompt · 412 tok · 38 tok/s · 0.4 s to first token

Reading left to right:

- **Prompt tokens** (`1200 prompt`) — how many tokens were in the request's prompt.
- **Generated tokens** (`412 tok`) — how many tokens have been produced so far.
- **Mean tok/s** (`38 tok/s`) — the average generation speed for that request since its first token.
- **Time to first token** (`0.4 s to first token`) — how long the request waited before the first output token appeared, including any time queued behind other rows.

The rate and time-to-first-token fields appear after the first token. While Pico is processing the prompt, the line shows the token counts. The section shows up to eight stat lines across all models. When more batched requests are active, the block shows `+ N more streams` for its remaining streams.

## What the section does not show

- **No cache hit/miss counts.** The section doesn't report prompt-cache reuse.
- **No per-user or per-request identity.** Streams are shown as anonymous slots on a model; the section does not attribute a request to the user or API key that made it.

## Try it now

Send some traffic so the Inference section has something live to report:

1. Start the server and load a model, then open the menu extra. With no traffic, the Inference section shows the model as **Idle — no active requests**.
2. Send one request that generates long enough to still be running when the section refreshes. A short prompt can finish inside the roughly two-second refresh, so ask for a long answer and raise the token cap:

   ```bash
   curl http://127.0.0.1:7426/v1/chat/completions \
     -H "Content-Type: application/json" \
     -d '{
       "model": "MODEL_NAME",
       "messages": [{ "role": "user", "content": "Write a long, detailed essay about the history of sailing." }],
       "max_completion_tokens": 2000,
       "stream": true
     }'
   ```

   Replace `MODEL_NAME` with an installed model — list them with `GET /v1/models`.
3. To drive batching, send several long requests at once against a batch-capable model:

   ```bash
   for i in 1 2 3 4 5; do
     curl -s http://127.0.0.1:7426/v1/chat/completions \
       -H "Content-Type: application/json" \
       -d '{
         "model": "MODEL_NAME",
         "messages": [{ "role": "user", "content": "Write a long, detailed essay about the history of sailing." }],
         "max_completion_tokens": 2000,
         "stream": true
       }' >/dev/null &
   done
   ```

## Verify it worked

- **One request against a batch-capable model:** the model block shows the engine and mode summary (for example, `MLX LLM · Batched 1/32`) and a stat line with live token counts and tok/s.
- **Several requests against a batch-capable model:** the active count rises — for example, `Batched 5/32` — as the requests share one engine.
- **Requests waiting to start** appear as `· N queued`. To see the count rise and drain on the batch path, send more simultaneous requests than the model's batch can hold and watch the mode summary.

## Troubleshooting

- **Symptom:** The Inference section does not appear at all.
  **Cause:** No model is resident — nothing is loaded in memory yet.
  **Fix:** Open the **Models** tab in the native app and select or load a model. Once it is resident, the section appears (showing **Idle — no active requests** until traffic arrives).
- **Symptom:** A model always shows **Single stream**, even when you send several requests at once.
  **Cause:** Pico loaded the model for single-stream inference. For example, the model's cache may prevent batching, or its weights may be split across a Mac Cluster.
  **Fix:** For requests that need to share a batch, choose a batch-capable model and confirm that the mode summary reads `Batched` while it serves the requests.
- **Symptom:** You sent a request but never saw its stat line.
  **Cause:** The generation finished inside the roughly two-second refresh window, so it was gone before the next update.
  **Fix:** Use the longer request above (raise `max_completion_tokens` and ask for a long answer), or send several at once so at least one is always in flight when the section refreshes.

## Diagnose a request

In Web Chat, ask Pico to diagnose a failed or stalled request. With **System Info** enabled and a tool-capable model, Pico can use `pico_diagnostics` to inspect request phases and effective settings. If your client shows the `X-Pico-Request-Id` response header, include its value so Pico can filter its diagnostic events to that request.

Signed-in accounts can inspect their own recorded events. Admins can also inspect events without account attribution. The [Request History settings](../getting-started/configure-settings.md#choose-what-request-history-records) determine what request-linked information is available.

## Next steps

- [Install and Run Pico AI Server](../getting-started/install-and-run-pico-ai-server.md)
- [Enable Built-in Tools](../enable-built-in-tools.md) — the System Info tool reports host memory, which pairs with watching inference load.
