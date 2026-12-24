---
title: Embeddings API
sidebar_position: 2
---

## Summary
Pico AI Server serves text embeddings from an installed embedding model over two routes: the OpenAI-compatible `POST /v1/embeddings` and the Ollama-compatible `POST /api/embed`. Both accept a single string or an array of strings and return one vector per input. Requests use an already-installed embedding model and never start a download.

## Endpoints

| Method | Path | Surface |
| --- | --- | --- |
| `POST` | `/v1/embeddings` | OpenAI-compatible |
| `POST` | `/api/embed` | Ollama-compatible |

## Authentication
The embeddings routes follow the same rule as the other inference endpoints. With sign-in not required (**Settings → Server → Allow access for**), you can call them without a key. With it on, send a valid `Authorization: Bearer <api-key>` or `X-API-Key: <api-key>` header. See [Authentication](../endpoint-summary.md#authentication).

## Supported embedding models
Pico serves embeddings only from this set of models, and only when the model is already installed. Name a model by its full Hugging Face ID or by its repository name (the part after `/`), ignoring case — for example, `Nemotron-3.5-Embed-1B-BF16` resolves to `nvidia/Nemotron-3.5-Embed-1B-BF16`.

| Model ID |
| --- |
| `nvidia/Nemotron-3.5-Embed-1B-BF16` |
| `nvidia/Nemotron-3-Embed-1B-BF16` |
| `mlx-community/all-MiniLM-L6-v2-bf16` |
| `mlx-community/Qwen3-Embedding-0.6B-bf16` |
| `mlx-community/Qwen3-Embedding-0.6B-4bit-DWQ` |
| `mlx-community/LFM2.5-Embedding-350M-4bit` |
| `microsoft/harrier-oss-v1-0.6b` |
| `BAAI/bge-small-en-v1.5` |
| `BAAI/bge-base-en-v1.5` |
| `BAAI/bge-m3` |
| `sentence-transformers/all-MiniLM-L6-v2` |
| `intfloat/multilingual-e5-small` |
| `nomic-ai/nomic-embed-text-v1.5` |
| `mixedbread-ai/mxbai-embed-large-v1` |

Pico selects `nvidia/Nemotron-3.5-Embed-1B-BF16` by default in its embedding configuration. Both HTTP routes require an explicit `model`. Each model serves its own native dimension; Pico does not reduce or expand vectors.

## Request fields (OpenAI)

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `model` | string | Yes | A supported, installed embedding model, by full ID or repository name |
| `input` | string or array of strings | Yes | One string, or up to 2,048 strings. See [Input limits](#input-limits) |
| `encoding_format` | string | No | `float` (default) or `base64`. See [Encoding format](#encoding-format) |
| `dimensions` | integer | No | If sent, it must equal the model's native dimension. Any other value returns `400` |
| `user` | string | No | An opaque end-user identifier for abuse monitoring |

### Input limits
Pico rejects an empty input, an empty or whitespace-only string, and more than 2,048 strings. Each string must be at most 32 KiB of UTF-8, and one request may carry at most 1 MiB of text in total. Oversized or empty inputs return `400`.

### Encoding format
`float` returns each vector as a JSON array of numbers. `base64` returns each vector as a Base64 string of its little-endian `float32` bytes. The OpenAI Python SDK requests `base64` by default and decodes it for you.

## Response (OpenAI)
The response object is a `list` whose `data` array holds one embedding per input, in request order.

```json
{
  "object": "list",
  "data": [
    {
      "object": "embedding",
      "index": 0,
      "embedding": [0.0123, -0.0456, "…"]
    }
  ],
  "model": "nvidia/Nemotron-3.5-Embed-1B-BF16",
  "usage": { "prompt_tokens": 0, "total_tokens": 0 }
}
```

Vectors are L2-normalized using each model's native pooling. Token usage is reported as `0` for both counts because PicoCore's embedder does not expose token counts.

## Examples

Install the model used below or substitute another installed embedding model. With **Require Sign-In** on, set `PICO_API_KEY` to your account’s API key. With sign-in off, omit the authorization header from both curl commands.

### OpenAI route (curl)

```bash
curl --fail-with-body http://127.0.0.1:7426/v1/embeddings \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -d '{
    "model": "nvidia/Nemotron-3.5-Embed-1B-BF16",
    "input": "hello world"
  }'
```

Expect one vector in `data[0].embedding`.

### OpenAI route (Python SDK)

```python
import os
from openai import OpenAI

pico = OpenAI(base_url="http://127.0.0.1:7426/v1", api_key=os.environ.get("PICO_API_KEY", "local"))
result = pico.embeddings.create(
    model="nvidia/Nemotron-3.5-Embed-1B-BF16",
    input=["hello world", "second passage"],
)
print(len(result.data), len(result.data[0].embedding))
```

### Ollama route (curl)

```bash
curl --fail-with-body http://127.0.0.1:7426/api/embed \
  -H "Authorization: Bearer $PICO_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "nvidia/Nemotron-3.5-Embed-1B-BF16",
    "input": ["hello world", "second passage"]
  }'
```

The Ollama route accepts an installed model with or without a `:latest` tag. It returns the vectors under `embeddings` with a `total_duration` in nanoseconds:

```json
{
  "model": "nvidia/Nemotron-3.5-Embed-1B-BF16",
  "embeddings": [[0.0123, -0.0456, "…"]],
  "total_duration": 12345678
}
```

The Ollama route ignores `truncate`, `options`, `keep_alive`, and `dimensions`.

## Errors

| Status | Meaning |
| --- | --- |
| `400` | Empty input, an empty string in the input, more than 2,048 inputs, text over the size limit, or a `dimensions` value that does not match the model |
| `404` | The model is not one of the supported embedding models, or it is supported but not installed |

## Edge cases
- A request never triggers a model download. Install the embedding model first; an uninstalled supported model returns `404` with a message that the model is not installed.
- An embedding model loads on first use and stays resident while requests use it. After about five minutes idle it is released, matching Ollama's default `keep_alive`.
- Embeddings for private document search and for uploaded [vector stores](../retrieval/files-and-vector-stores-api.md) are produced internally and are not affected by these request fields.
