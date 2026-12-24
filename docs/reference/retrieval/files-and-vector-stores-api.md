---
title: Files and Vector Stores API
sidebar_position: 1
---

## Summary
Pico AI Server exposes OpenAI-compatible **Files** and **Vector Stores** APIs so a client can upload documents, index them into a searchable store, and search them directly or through the `file_search` tool in the [Responses API](../openresponses-api.md). Each upload and store is private to the account that created it and is backed by a local PicoCore index embedded with the installed Nemotron 3.5 model.

## Requirements and access
- Sign-in must be required (**Settings → Server → Allow access for**), and you must call these routes as a signed-in human account whose role allows document storage. Other callers, including the built-in user when sign-in is off, receive `401`.
- A request for a file or store owned by another account returns `404`. Accounts never see each other's uploads or stores.
- Install the `nvidia/Nemotron-3.5-Embed-1B-BF16` embedding model so stores can be indexed, and install a local chat model to answer with `file_search`.

Uploads and stores persist separately from chat attachments and from the [document libraries](../../user-guide/documents/search-your-documents.md) used by `search_documents`. They use their own local PicoCore indexes. See [Citations](../openresponses-api.md#citations) for how to identify a file in an answer.

## Files API

| Method | Path | Notes |
| --- | --- | --- |
| `POST` | `/v1/files` | Upload a file as `multipart/form-data` |
| `GET` | `/v1/files` | List your files, optionally `?purpose=` |
| `GET` | `/v1/files/{file_id}` | Retrieve one file's metadata |
| `GET` | `/v1/files/{file_id}/content` | Download the stored bytes |
| `DELETE` | `/v1/files/{file_id}` | Delete a file |

Upload a file with two multipart parts: `file` (with a filename) and `purpose`. The filename must be at most 255 bytes and contain no slash, backslash, or newline. The `purpose` is a short non-empty string (at most 64 bytes). An upload body may be up to 100 MiB.

A file object looks like this:

```json
{
  "id": "file_…",
  "object": "file",
  "bytes": 1024,
  "created_at": 1734220800,
  "filename": "notes.txt",
  "purpose": "assistants"
}
```

Deleting a file returns `{ "id": "file_…", "object": "file", "deleted": true }` and detaches that file from every store that held it.

## Vector Stores API

| Method | Path | Notes |
| --- | --- | --- |
| `POST` | `/v1/vector_stores` | Create a store, optionally with `file_ids` |
| `GET` | `/v1/vector_stores` | List your stores |
| `GET` | `/v1/vector_stores/{id}` | Retrieve one store |
| `DELETE` | `/v1/vector_stores/{id}` | Delete a store |
| `POST` | `/v1/vector_stores/{id}/files` | Attach an uploaded file |
| `GET` | `/v1/vector_stores/{id}/files` | List the store's files |
| `GET` | `/v1/vector_stores/{id}/files/{file_id}` | Retrieve one store file |
| `DELETE` | `/v1/vector_stores/{id}/files/{file_id}` | Detach a file from the store |
| `POST` | `/v1/vector_stores/{id}/search` | Search the store |

A store attaches files from the Files API and indexes them in the background. A store object reports its progress:

```json
{
  "id": "vs_…",
  "object": "vector_store",
  "created_at": 1734220800,
  "name": "Notes",
  "usage_bytes": 2048,
  "file_counts": { "in_progress": 0, "completed": 1, "failed": 0, "cancelled": 0, "total": 1 },
  "status": "completed",
  "last_active_at": 1734220800
}
```

`status` is `in_progress` while any file is still indexing and `completed` once indexing settles. Poll the store until `status` is `completed`, then check `file_counts.failed` before searching. A store file carries its own `status` of `in_progress`, `completed`, or `failed`, with a `last_error` when it failed.

### Limits and supported options
- Index up to 512 files per store and up to 64 MiB per file.
- Only automatic chunking is supported. Send `chunking_strategy` as `{"type": "auto"}` or omit it; any other value returns `400`.
- `expires_after`, `metadata`, per-file `attributes`, search `filters`, custom rankers, and static chunking are not supported and return `400`.
- A pending import resumes on the first access after a server restart.
- Searching a store while its index is being updated returns `409`.

### Search a store
`POST /v1/vector_stores/{id}/search` accepts a `query` that is one string or an array of up to five strings; each is embedded and searched separately and the results are merged. Options:

| Field | Type | Notes |
| --- | --- | --- |
| `query` | string or array | One to five queries |
| `max_num_results` | integer | 1–50, default 10 |
| `ranking_options.score_threshold` | number | 0–1; drops lower-scoring passages |

Results contain text passages only. Images and PDF pages contribute to a store only when they have a text transcript; the search does not return original images. The response is a `vector_store.search_results.page` whose `data` holds results with `file_id`, `filename`, `score`, and a `content` array of `{ "type": "text", "text": "…" }`.

## Search with the Responses API (`file_search`)
The Responses API can search your stores automatically. Add one hosted `file_search` tool to a [`POST /v1/responses`](../openresponses-api.md) request:

```json
{ "type": "file_search", "vector_store_ids": ["vs_…"] }
```

- Use exactly one `file_search` tool, with one to eight of your own stores and no other tools in the same request. `max_num_results` (1–50, default 8) and `ranking_options.score_threshold` (0–1) are allowed; filters, custom rankers, and static chunking are not.
- With `tool_choice` set to `auto` (the default) or `required`, Pico runs one lookup on the last user question before generating. `tool_choice: "none"` skips the lookup.
- Both streaming and non-streaming responses include a `file_search_call` output item. Add `include: ["file_search_call.results"]` to receive the retrieved passages. When the model emits valid numbered references, the answer carries file citations.

## Examples

Create a plain text file named `notes.txt` containing “The project acceptance code is ORCHID.” Set `PICO_TOKEN` to your account’s API key. Run either example from the folder containing the file.

### Upload a file (curl)

```bash
curl --fail-with-body http://127.0.0.1:7426/v1/files \
  -H "Authorization: Bearer $PICO_TOKEN" \
  -F purpose=assistants \
  -F file=@notes.txt
```

Expect a file object with an `id` and the filename `notes.txt`. The upload stays in your account until you delete it.

### End to end (Python SDK)
Set `PICO_URL` to the server root and `PICO_MODEL` to an installed chat model ID. This example creates its own upload and store, searches them, then deletes both. Look for `ORCHID` in the search results and the answer.

```python
import os, time
from openai import OpenAI

pico = OpenAI(base_url=os.environ["PICO_URL"].rstrip("/") + "/v1",
              api_key=os.environ["PICO_TOKEN"])

with open("notes.txt", "rb") as source:
    upload = pico.files.create(file=source, purpose="assistants")

store = pico.vector_stores.create(name="Notes", file_ids=[upload.id])
deadline = time.monotonic() + 300
while store.status == "in_progress":
    if time.monotonic() > deadline:
        raise TimeoutError(store.id)
    time.sleep(1)
    store = pico.vector_stores.retrieve(store.id)
if store.file_counts.failed:
    raise RuntimeError(pico.vector_stores.files.list(vector_store_id=store.id).data)

question = "What is the project acceptance code?"
print(pico.vector_stores.search(vector_store_id=store.id, query=question).data)

answer = pico.responses.create(
    model=os.environ["PICO_MODEL"], input=question,
    tools=[{"type": "file_search", "vector_store_ids": [store.id]}],
    include=["file_search_call.results"],
)
print(answer.output_text)

# Clean up. Deleting the store keeps the upload; delete it too when finished.
pico.vector_stores.delete(store.id)
pico.files.delete(upload.id)
```

## Errors

| Status | Meaning |
| --- | --- |
| `400` | Malformed multipart upload, a missing file or purpose, or an unsupported store or search option (filters, custom ranker, static or non-automatic chunking, too many queries) |
| `401` | The caller is not a signed-in account allowed to store documents |
| `404` | No such file or store for this account |
| `409` | A search arrived while the store's index was being updated |

## Edge cases
- Detaching a file from a store, or deleting a store, preserves the underlying upload. Delete the upload separately to remove its bytes.
- Deleting an upload detaches it from every store that referenced it.
- Token usage is not reported for indexing or search.
