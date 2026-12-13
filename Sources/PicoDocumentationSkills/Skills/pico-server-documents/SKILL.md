---
name: pico-server-documents
description: "Set up private document search in Pico AI Server. Connect PostgreSQL or Qdrant, index a person's folders, or diagnose missing search results and citations."
keywords:
  - Documents settings
  - search_documents
  - pgvector
  - Qdrant
  - private folders
  - document citations
---

# Search a person's documents

- Turn on **Settings → Accounts → Require Sign-In** and enable a human account with an API key. In **Settings → Documents**, choose a backend: **On This Mac** (no external database; the default for a new setup), **PostgreSQL + pgvector** with permission to create schemas, or **Qdrant** 1.20 or later. Enter any connection details and choose **Enable Search**. First setup downloads the local MiniLM embedding model if needed.
- Under **Private Folders**, select the **Pico user** and choose **Link Folder…** to index an existing folder for that account. Pico also syncs the account's personal folder. Wait for **Folder sync is up to date.**
- Sign in as the same person and ask a tool-capable model to search for a passage and cite its file. The read-only `search_documents` tool returns matching passages with source paths and available page, sheet, or slide references. Each request searches the signed-in person's index. Pass a passage's `document_id` to search only that file, or omit it to search everything.
- If the role uses a **Custom** policy, allow **Search Documents** in **Settings → Tools → Server Tools → Role permissions** after enabling the database. The **Read-only tools** policy includes it.

[Search Your Documents](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/documents/search-your-documents.md)
