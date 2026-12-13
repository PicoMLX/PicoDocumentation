---
title: Models API
sidebar_position: 2
---

## Summary
Use these endpoints to list available models, look up metadata, and manage which installed model is loaded. The admin downloads models in the native app.

## Endpoints
- `GET /v1/models`
- `GET /api/tags`
- `GET /api/ps`
- `POST /api/show`
- `POST /models/load`, `POST /models/unload`, and `POST /models/context-length`

## `GET /v1/models`
OpenAI-compatible list of available models.

Parameters: none.

Example request

```bash
curl http://127.0.0.1:7426/v1/models
```

Example response

```json
{
  "object": "list",
  "data": [
    {
      "id": "DeepSeek-R1-Distill-Qwen-14B-8bit",
      "object": "model",
      "created": 1740592086,
      "owned_by": "Pico AI Server",
      "status": {"value": "loaded"}
    }
  ],
  "models": [
    {
      "name": "DeepSeek R1 Distill Qwen 14B 8-bit",
      "model": "DeepSeek-R1-Distill-Qwen-14B-8bit"
    }
  ]
}
```

Fields

| Field | Type | Notes |
| --- | --- | --- |
| `object` | string | Always `list` |
| `data[].id` | string | The identifier to send as `model` in generation requests. Pico uses the last component of the catalog model ID, or the full ID if the short name would collide. Models served by another engine use their configured IDs |
| `data[].object` | string | Always `model` |
| `data[].created` | number | Unix seconds from the local model record's last-modified time. Engine-routed models report `0` |
| `data[].owned_by` | string | Always `Pico AI Server` in the current build |
| `data[].status.value` | string | One of `loaded`, `loading`, `unloaded`, or `failed`. Engine-routed models report `loaded` because the engine can open them on demand |
| `models[].name` | string | Display name |
| `models[].model` | string | Corresponding `data[].id` |

## `GET /api/tags`
Ollama-compatible list of available models.

Parameters: none.

Example request

```bash
curl http://127.0.0.1:7426/api/tags
```

Example response excerpt

```json
{
  "models": [
    {
      "name": "MODEL_NAME:latest",
      "model": "MODEL_ID:latest",
      "size": 1234567890,
      "digest": "",
      "details": {
        "format": "mlx",
        "parent_model": "",
        "family": "MODEL_FAMILY",
        "parameter_size": "PARAMETER_SIZE",
        "quantization_level": "QUANTIZATION"
      }
    }
  ]
}
```

Fields

| Field | Type | Notes |
| --- | --- | --- |
| `models[].name` | string | Pico display name with `:latest` appended for catalog models. Models supplied directly by another engine use their exact IDs |
| `models[].model` | string | Identifier to pass to `pico run`. Catalog IDs include `:latest`. Models supplied directly by another engine use their exact IDs |
| `models[].size` | integer | Stored model size |
| `models[].digest` | string | SHA if available, else empty string |
| `models[].details.format` | string | `mlx` for catalog models, empty for models supplied directly by another engine |
| `models[].details.parent_model` | string | Empty string in the current build |
| `models[].details.family` | string | Model family from Pico metadata |
| `models[].details.parameter_size` | string | Parameter-size string from Pico metadata |
| `models[].details.quantization_level` | string | Quantization string from Pico metadata |

## `GET /api/ps`
Ollama-compatible process list.

Parameters: none.

Example request

```bash
curl http://127.0.0.1:7426/api/ps
```

Example response excerpt

```json
{
  "models": [
    {
      "name": "MODEL_NAME:latest",
      "model": "MODEL_ID:latest",
      "expires_at": "2026-03-28T19:00:00Z",
      "details": {
        "format": "mlx"
      }
    }
  ]
}
```

This is the list behind [`pico ps`](../../user-guide/getting-started/use-the-pico-cli.md). It includes only catalog models held in memory by Pico's local MLX scheduler. A model that another engine opens on demand can appear as `loaded` in `GET /v1/models` and still be absent here. An empty `models` array is valid.

`expires_at` gives the scheduled idle deadline in UTC. The value `4001-01-01T00:00:00Z` means the scheduler has no idle deadline for this model, for example while a request is using it.

## `POST /api/show`
Ollama-compatible model metadata lookup.

Parameters

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `model` | string | Yes | An installed catalog model's full ID or short name, with or without `:latest` |

Example request

```bash
curl http://127.0.0.1:7426/api/show \
  -H "Content-Type: application/json" \
  -d '{
    "model": "MODEL_NAME:latest"
  }'
```

Example response excerpt

```json
{
  "modelfile": "",
  "parameters": "num_ctx 4096",
  "template": "",
  "details": {
    "format": "mlx",
    "family": "llama",
    "parameter_size": "PARAMETER_SIZE",
    "quantization_level": "QUANTIZATION"
  },
  "model_info": {
    "llama.context_length": 4096
  },
  "capabilities": ["completion", "thinking", "tools"]
}
```

Notes

| Field | Notes |
| --- | --- |
| `details.family` | Hard-coded to `llama` in the current build |
| `parameters`, `model_info["llama.context_length"]` | Reports the model's context length override when one is set. Without an override, reports `4096` |
| `capabilities` | Derived from model tags such as reasoning, tools, and vision |

## Model lifecycle

Send each request with a JSON body containing a `model` identifier from `GET /v1/models`. These routes are also used by the WebUI.

| Endpoint | Effect |
| --- | --- |
| `POST /models/load` | Loads a local MLX model and prepares it for inference. It does not change the default model. A model served by another engine opens on its first inference request. On a paired cluster, loading a cluster model selects it on both Macs |
| `POST /models/unload` | Releases a local MLX model from memory. If the model is in use, the request returns `409`. Unloading does not change the default model, and unloading the selected cluster model clears the selection on both Macs |
| `POST /models/context-length` | Set `context_length` to a positive integer to override the context window for a catalog model. Send `null` to clear the override |

Loading and unloading return the model identifier and a `status.value` of `loaded` or `unloaded`. Both leave the saved default model unchanged.

## Errors

| Status | Meaning | Notes |
| --- | --- | --- |
| `404` | Model not found | The requested model has no matching entry for this operation. Models supplied directly by another engine can run without a catalog entry for `/api/show` or `/models/unload` |
| `409` | Model in use | Wait for active requests to finish before unloading the model |
| `500` | Server could not read model metadata | Applies to all model routes when the local model store fails |
| `501` | Unload unavailable | Another engine manages this catalog model. Pico leaves it registered |

## Edge cases
- Empty arrays are valid when no models are available yet.
- An exact model ID registered by another engine takes precedence over a local short name. Use the full catalog ID from `GET /api/tags` when models share a short name. For `/api/show`, `/models/load`, and `/models/unload`, a full ID must match the repository as well as the model name. A partial name doesn't select a model.
- A missing model on `/api/show` returns `404`. A `500` from this route means the model store itself failed, not that the model was absent.
- Client apps can list models, but they cannot download models through these routes.
