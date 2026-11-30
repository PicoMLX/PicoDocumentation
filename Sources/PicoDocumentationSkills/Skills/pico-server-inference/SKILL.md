---
name: pico-server-inference
description: "Monitor Pico AI Server throughput, queueing, and memory. Interpret batch and single-stream status, tune idle unloading, and investigate slow generations."
keywords:
  - tokens per second
  - time to first token
  - queue depth
  - batch inference
  - model idle timeout
  - startup preload
  - out of memory
---

# Monitor inference and memory

- Open the Pico menu bar and check **Inference** while requests run. Pico shows active and queued counts, resident models, and available per-request token counts, throughput, and time to first token.
- Pico batches automatically when the model and request support it. Compatible vision models can batch image requests. Video requests and some model architectures use a single stream. Excess work can queue and raise latency before the first token.
- Use **Settings → Inference → Memory** to control **Unload idle models after** or use **Unload Idle Models Now**. Use **Load default model at startup** to preload a supported local model on a standalone Mac. A previous fatal launch can skip that preload once.
- For a slow request, compare one request in isolation with a parallel run. Stream if you need early tokens. Check queueing and prompt processing before assuming a timeout or aggressively retrying.
- Use the **About Pico Server** window for the engine versions when reporting a problem.

[Monitor Inference Activity](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/monitoring/monitor-inference-activity.md) · [Concurrency and Throughput](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/concurrency-and-throughput.md)
