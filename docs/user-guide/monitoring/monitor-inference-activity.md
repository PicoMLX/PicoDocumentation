---
title: Monitor Inference Activity
sidebar_position: 1
description: Read the menu extra's Models in Memory section to see which models are resident, whether they are batching or running single stream, and live per-request throughput.
---

Pico AI Server's menu extra shows what the engine is doing right now — which models are loaded, how requests are being scheduled, and how fast each one is generating — in its **Models in Memory** section. This is the quickest way to confirm the server is serving traffic and to spot when requests are queuing up.

Open the menu extra from the menu bar while the server is running. The section updates on its own about every two seconds while the menu is open; you do not need to reload anything.

## When activity appears

**Models in Memory** lists every model that is **resident** (loaded in memory). If nothing is loaded, it shows `No models loaded`.

A resident model that is not currently handling any requests shows no per-request details — it is ready and waiting. The live activity appears as soon as a request arrives.

## Reading a model row

Each resident model appears once, as a row with a live **activity label** on its right:

- **A running or queued count** — such as `3 running`, `2 queued`, or `3 running · 2 queued` — while the model is serving requests.
- **`Embeddings Model`** — for a resident embedder. Embedders have their own lifetime and are shown without an eviction action.

Text and vision containers that belong to the same model share one row. **Clear Idle** unloads eligible idle chat models. Use a model's remove-from-memory button to unload it individually.

### Mode summary: batched vs. single stream

Beneath a busy model, Pico shows a details block. The first line identifies the backend as `MLX LLM` for the text engine or `MLX VLM` for the vision engine. The scheduling mode follows the engine name, as in `MLX LLM · Batched 3/32 · 2 queued`.

- **`Batched 3/32 · 2 queued`** — the model can batch requests. Three requests are active, the batch has 32 slots, and two requests are waiting to start.
- **`Single stream`** — the model runs one request at a time. Additional requests wait until the current one finishes. A `· N queued` suffix appears when requests are waiting.

Batching depends on the model's architecture and the request. Compatible vision models can batch text and image requests. Video requests use a single stream.

### Streaming experts from SSD

Some models have more expert weights than fit in memory. On a supported build, Pico keeps such a model loaded by reading its experts from SSD instead of holding them all in memory, reserving the fixed weights and a cache sized to the memory available. When a model's live container is reading experts this way, Pico adds a secondary **Streaming from SSD** line beneath that model.

The line reflects what the running container is doing, not a setting you chose:

- It appears only while a busy model streams its experts. A model whose experts fit in memory does not show it.
- Offloading only a model's n-gram tables does not count as expert streaming, so a model using those alone does not show the line.
- A model's aliases and backends share one row, so the line appears once per model. Idle readers and active models that are not streaming do not show it.

### Per-request stats

Under the mode summary, each active request running in a batch can show a stat line:

> 1200 prompt · 412 tok · 38 tok/s · 0.4 s to first token

Reading left to right:

- **Prompt tokens** (`1200 prompt`) — how many tokens were in the request's prompt.
- **Generated tokens** (`412 tok`) — how many tokens have been produced so far.
- **Mean tok/s** (`38 tok/s`) — the average generation speed for that request since its first token.
- **Time to first token** (`0.4 s to first token`) — how long the request waited before the first output token appeared, including any time queued behind other rows.

The rate and time-to-first-token fields appear after the first token. While Pico is processing the prompt, the line shows the token counts only. The section shows up to eight stat lines across all models. When more batched requests are active, a model's block ends with `+ N more streams` for its remaining streams.

## What the section does not show

- **No cache hit/miss counts.** The section doesn't report prompt-cache reuse.
- **No per-user or per-request identity.** Streams are shown as anonymous slots on a model; the section does not attribute a request to the user or API key that made it.

## Try it now

Send some traffic so the section has something live to report:

1. Start the server and load a model, then open the menu extra. With no traffic, the model's row shows no per-request details.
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

   Replace `MODEL_NAME` with an installed model from `GET /v1/models`. When sign-in is required, add `-H "Authorization: Bearer $PICO_API_KEY"` to each request after setting `PICO_API_KEY` to your account key.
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

- **One request against a batch-capable model:** the model's row shows a running count, and its details block shows a mode summary and a stat line with live token counts and tok/s. For example, a text model with 32 batch slots shows `MLX LLM · Batched 1/32`.
- **Several requests against a batch-capable model:** the active count rises — for example, `Batched 5/32` — as the requests share one engine.
- **Requests waiting to start** appear as `· N queued`. To see the count rise and drain on the batch path, send more simultaneous requests than the model's batch can hold and watch the mode summary.

## Troubleshooting

- **Symptom:** A loaded model shows no activity at all.
  **Cause:** No requests are in flight, or the generation finished inside the roughly two-second refresh window.
  **Fix:** Use the longer request above (raise `max_completion_tokens` and ask for a long answer), or send several at once so at least one is always in flight when the section refreshes.
- **Symptom:** `Models in Memory` shows `No models loaded`.
  **Cause:** Nothing is resident yet.
  **Fix:** Open **Settings → Models** in the native app and choose a **Default model**, or send a request to load one. Once it is resident, its row appears.
- **Symptom:** A model always shows **Single stream**, even when you send several requests at once.
  **Cause:** Pico loaded the model for single-stream inference. For example, the model's cache may prevent batching, or its weights may be split across a Mac Cluster.
  **Fix:** For requests that need to share a batch, choose a batch-capable model and confirm that the mode summary reads `Batched` while it serves the requests.

## Diagnose a request

In Web Chat, ask Pico to diagnose a failed or stalled request. With **System Information** enabled and a tool-capable model, Pico can use `pico_diagnostics` to inspect request phases and effective settings. If your client shows the `X-Pico-Request-Id` response header, include its value so Pico can filter its diagnostic events to that request.

For a Mac Cluster, ask for the **cluster** section on the host. If the model failed to start before you sent a request, an administrator can [trace the startup attempt](../networking/troubleshoot-a-mac-cluster.md#trace-one-startup) on each Mac, even after returning to standalone operation.

Signed-in accounts can inspect their own recorded events. Admins can also inspect events without account attribution. The [Request History settings](../getting-started/configure-settings.md#choose-what-request-history-records) determine what request-linked information is available.

## Next steps

- [View the Dashboard](../webui/view-the-dashboard.md)
- [Use the Menu Bar Menu](../getting-started/use-the-menu-bar-menu.md)
- [Install and Run Pico AI Server](../getting-started/install-and-run-pico-ai-server.md)
- [Enable Built-in Tools](../enable-built-in-tools.md) — the System Info tool reports host memory, which pairs with watching inference load.
