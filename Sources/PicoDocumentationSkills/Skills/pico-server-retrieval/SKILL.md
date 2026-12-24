---
name: pico-server-retrieval
description: "Upload files to Pico AI Server, index them into vector stores, and search them directly or with the Responses file_search tool."
keywords:
  - POST /v1/files
  - POST /v1/vector_stores
  - vector store search
  - file_search
  - vector_store_ids
  - file citations
---

# Upload, index, and search files

- Require sign-in (**Settings → Server → Allow Access For → Only People You Invite**) and call as a signed-in human account allowed to store documents; other callers get `401`, and another account's files or stores return `404`. Install `nvidia/Nemotron-3.5-Embed-1B-BF16` to index and a local chat model to answer.
- Upload with `POST /v1/files` as `multipart/form-data` parts `file` (with a filename) and `purpose`, up to 100 MiB. Manage uploads with `GET`/`DELETE /v1/files/{id}` and `GET /v1/files/{id}/content`.
- Create a store with `POST /v1/vector_stores` (optionally `file_ids`), attach more with `POST /v1/vector_stores/{id}/files`, and poll `GET /v1/vector_stores/{id}` until `status` is `completed`, then check `file_counts.failed`. Index up to 512 files per store and 64 MiB per file. Only automatic chunking is supported; `expires_after`, `metadata`, `attributes`, filters, custom rankers, and static chunking return `400`.
- Search with `POST /v1/vector_stores/{id}/search`: `query` is one to five strings, `max_num_results` is 1–50 (default 10), optional `ranking_options.score_threshold` is 0–1. Results are text passages; a search during an index update returns `409`.
- In the Responses API, add one `file_search` tool with `vector_store_ids` (1–8 of your stores) and no other tools. It runs one lookup on the last user question; add `include: ["file_search_call.results"]` to see the passages. Detaching or deleting a store keeps the upload; delete the upload separately.

[Files and Vector Stores API](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/reference/retrieval/files-and-vector-stores-api.md)
