---
name: pico-server-inference
description: "Monitor Pico AI Server throughput, queueing, and memory. Interpret batch and single-stream status, tune idle unloading, and investigate slow generations."
keywords:
  - tokens per second
  - time to first token
  - queue depth
  - batch inference
  - dashboard benchmarks
  - model idle timeout
  - startup preload
  - EngineRouter version
  - out of memory
---

# Monitor inference and memory

- Open the Pico menu bar and check **Models in Memory**. A busy model shows running and queued counts, its MLX LLM or MLX VLM backend, and available per-request token counts, throughput, and time to first token. Resident embedders appear as **Embeddings Model**. **Clear Idle** unloads eligible idle chat models.
- Open **Dashboard** in Web Chat for live **Overview**. Administrators and the local owner also have **History**, **Activity**, exports, and **Benchmarks**. A signed-in browser uses its account role even on localhost.
- Pico batches automatically when the model and request support it. Compatible vision models can batch image requests. Video requests and some model architectures use a single stream. Excess work can queue and raise latency before the first token.
- Use **Settings → Models → Memory** to set **Remove inactive models from memory**, or choose **Free Up Memory** to unload idle models now. Use **Load default model when Pico opens** to preload a supported local model on a standalone Mac. A previous fatal launch can skip that preload once.
- For a slow request, compare one request in isolation with a parallel run. Stream if you need early tokens. Check queueing and prompt processing before assuming a timeout or aggressively retrying.
- For `insufficient_memory`, check the **Not enough memory** notice on the server Mac. A refusal returns HTTP `503` or an error event if streaming has started. Quit other apps or unload idle models, then retry.
- Open **About Pico Server** for the app and engine package versions. Check **Engine** in **Settings → Advanced** for the active chat engine. If EngineRouter is missing, Pico can use MLX temporarily for compatible models. **Use MLX** saves that choice. After installing a new EngineRouter build, use **Reconnect** if connected or **Try Again** when offered. The engine menu in **Settings → Models → Browse Models…** only filters the catalog you browse. A developer build serving a Local Code checkpoint shows an additional **Local Code** version in About.

[View the Dashboard](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/webui/view-the-dashboard.md) · [Monitor Inference Activity](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/monitoring/monitor-inference-activity.md) · [Concurrency and Throughput](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/concurrency-and-throughput.md) · [Check App and Engine Versions](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/getting-started/check-app-and-engine-versions.md)
