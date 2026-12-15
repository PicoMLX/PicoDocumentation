---
name: pico-server-embeddings
description: "Generate text embeddings from Pico AI Server's OpenAI and Ollama embedding routes, choose a supported model, and handle input limits and errors."
keywords:
  - POST /v1/embeddings
  - POST /api/embed
  - encoding_format
  - embedding model
  - Nemotron embed
  - base64 embeddings
---

# Generate embeddings

- Use `POST /v1/embeddings` (OpenAI-compatible) or `POST /api/embed` (Ollama-compatible). Both take `input` as one string or an array of up to 2,048 nonblank strings, with at most 32 KiB per string and 1 MiB per request, and return one vector per input.
- Set `model` to a supported, already-installed embedding model, by full Hugging Face ID or by repository name. The default is `nvidia/Nemotron-3.5-Embed-1B-BF16`. A request never starts a download: an unsupported model or an uninstalled one returns `404`.
- On the OpenAI route, `encoding_format` is `float` (default) or `base64` (little-endian `float32`). `dimensions`, if sent, must equal the model's native dimension or the request returns `400`. Token usage is reported as `0`.
- The Ollama route returns vectors under `embeddings` with a `total_duration`, and ignores `truncate`, `options`, `keep_alive`, and `dimensions`.
- The embeddings routes follow the same **Require Sign-In** authentication as the other inference endpoints.

[Embeddings API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/embeddings/embeddings-api.md)
