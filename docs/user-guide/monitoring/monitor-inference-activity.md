---
title: Monitor Inference Activity
sidebar_position: 1
description: Read the menu extra's Models in Memory section to see which models are resident, whether they are batching or running single stream, and live per-request throughput.
---

Pico AI Server's menu extra lists every resident model in a live **Models in Memory** section, so you can see what the engine is doing right now — which models are loaded, how requests are being scheduled, and how fast each one is generating. This is the quickest way to confirm the server is serving traffic and to spot when requests are queuing up.

Open the menu extra from the menu bar while the server is running. The section updates on its own about every two seconds; you do not need to reload anything.

## What the section shows

**Models in Memory** lists each model that is loaded, whether or not it is handling requests. If nothing is loaded, the section shows a single line:

> No models loaded

Each resident model gets one row with a status light, the model's name, and an **activity label** on the right:

- A busy model shows its live request counts: `3 running`, `2 queued`, or `3 running · 2 queued`.
- An idle language model shows `Idle`, and a model still loading shows `Loading`.
- A resident embedding model shows `Embeddings Model`.

The status light is green while the model is actively generating, yellow while it is loading or holding queued work, and gray while it is idle.

A busy model adds a detail block below its row (see [Reading a busy model](#reading-a-busy-model)). Idle models and embedders stay on their single line.

### Unload a model

Each model you can unload has a trash button on its row that removes it from memory. When one or more models are idle, a **Clear Idle** button appears in the section header and unloads all of them at once. A model that is running or has queued requests keeps its place and is not cleared.

## Reading a busy model

A model handling requests shows a detail block under its row. The first line names the engine and summarizes how requests are being scheduled, and each active request in a batch can add its own stat line.

### Mode summary: batched vs. single stream

The first detail line reads `MLX LLM · <mode>` (or `MLX VLM` for a vision model), where the mode summary tells you how this model handles concurrent requests:

- **`Batched 3/32 · 2 queued`** — the model can batch requests. Three requests are active, the batch has 32 slots, and two requests are waiting to start. The counts include requests using the model's single-stream path.
- **`Single stream`** — the model runs one request at a time. Additional requests wait until the current one finishes. When requests are waiting, the line adds `· N queued`.

Batching depends on the model's architecture and the request. Compatible vision models can batch text and image requests. Video requests use a single stream. Use the live mode summary to check how Pico is serving a loaded model.

### Per-request stats

An active request running in a batch can show this stat line:

> 1200 prompt · 412 tok · 38 tok/s · 0.4 s to first token

Reading left to right:

- **Prompt tokens** (`1200 prompt`) — how many tokens were in the request's prompt.
- **Generated tokens** (`412 tok`) — how many tokens have been produced so far.
- **Mean tok/s** (`38 tok/s`) — the average generation speed for that request since its first token.
- **Time to first token** (`0.4 s to first token`) — how long the request waited before the first output token appeared, including any time queued behind other rows.

The rate and time-to-first-token fields appear after the first token. While Pico is processing the prompt, the line shows the token counts. The section shows up to eight stat lines across all models. When more batched requests are active, a model shows `+ N more streams` for its remaining streams.

## What the section does not show

- **No cache hit/miss counts.** The section doesn't report prompt-cache reuse.
- **No per-user or per-request identity.** Streams are shown as anonymous slots on a model; the section does not attribute a request to the user or API key that made it.

## Try it now

Send some traffic so a resident model has something live to report:

1. Start the server and load a model, then open the menu extra. With no traffic, the model's row shows `Idle`.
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

- **One request against a batch-capable model:** the model's activity label changes to `1 running`, and its detail block shows a mode summary of `Batched 1/32` with a stat line of live token counts and tok/s.
- **Several requests against a batch-capable model:** the active count rises — for example, `Batched 5/32` — as the requests share one engine.
- **Requests waiting to start** appear as `· N queued` in the mode summary and in the row's activity label. To see the count rise and drain on the batch path, send more simultaneous requests than the model's batch can hold.

## Troubleshooting

- **Symptom:** The **Models in Memory** section shows `No models loaded`.
  **Cause:** Nothing is loaded in memory yet.
  **Fix:** Open the **Models** tab in the native app and select or load a model. Its row appears in the section, showing `Idle` until traffic arrives.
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
