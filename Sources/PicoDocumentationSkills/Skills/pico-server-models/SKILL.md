---
name: pico-server-models
description: "Download and manage Pico AI Server models and storage. Find model IDs and capabilities, inspect loaded models, change the default, and use model lifecycle routes."
keywords:
  - download language model
  - Hugging Face
  - model library
  - GET /v1/models
  - POST /api/show
  - context length
  - embeddings
---

# Manage Pico AI Server models

- Use **Settings → Models → Browse Models…** to download or import models. **Storage & Accounts** in the same pane has **Model location** and the Hugging Face sign-in. Turn Pico off before moving the models.
- Use the exact `data[].id` returned by `GET /v1/models` as an inference request's `model`. The list can also include display names in `models[].name`. Ollama clients can list models through `GET /api/tags`.
- Use `POST /api/show` with `{"model":"MODEL_ID"}` for capability tags such as vision or tools. The reported `num_ctx` uses the stored context override or Pico's fallback.
- `GET /api/ps` and `pico ps` list models in memory on the local MLX scheduler. Other engines can report a model as available on demand without it appearing here. An `expires_at` of `4001-01-01T00:00:00Z` means no idle deadline is scheduled.
- Set **Default model** in **Settings → Models**. Clients can use `POST /models/load` to prepare a model and `POST /models/unload` to release it. These can change the cluster selection on paired Macs and leave the saved default unchanged. An in-use model can return 409 on unload. A 501 response means another engine manages the model and Pico left it registered. Use `POST /models/context-length` with `context_length` to set or clear an override.
- Install a supported embedding model from **Settings → Models → Browse Models…** before calling `POST /v1/embeddings` (OpenAI) or `POST /api/embed` (Ollama). Both routes require a model ID. See `pico-server-embeddings` for input limits and encoding options.

[Download and Manage Models](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/getting-started/download-and-manage-models.md) · [Models API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/models/models-api.md) · [Embeddings API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/embeddings/embeddings-api.md)
