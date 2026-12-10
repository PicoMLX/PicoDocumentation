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

- Use **Settings → Models** to download or import models. Use **Settings → Library** for the storage folder and Hugging Face sign-in. Stop the server before moving the library.
- Use the exact `data[].id` returned by `GET /v1/models` as an inference request's `model`. The list can also include display names in `models[].name`. Ollama clients can list models through `GET /api/tags`.
- Use `POST /api/show` with `{"model":"MODEL_ID"}` for capability tags such as vision or tools. The reported `num_ctx` uses the stored context override or Pico's fallback. `GET /api/ps` reports model availability and expiry information.
- Set the default model in **Settings → Web Chat**. Clients can use `POST /models/load` to load an installed model (it does not change the default), `POST /models/unload` to unload an installed model, and `POST /models/context-length` with `context_length` to set or clear an override. An in-use model can return 409 on unload.
- Pico can manage local embedding models. The current HTTP server leaves `/v1/embeddings` and `/api/embed` unregistered.

[Download and Manage Models](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/getting-started/download-and-manage-models.md) · [Models API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/models/models-api.md) · [Embeddings API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/embeddings/embeddings-api.md)
