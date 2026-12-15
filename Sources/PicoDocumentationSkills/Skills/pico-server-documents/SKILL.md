---
name: pico-server-documents
description: "Set up private document search in Pico AI Server. Choose On This Mac, PostgreSQL, or Qdrant, index a person's folders, or diagnose missing search results and citations."
keywords:
  - Documents settings
  - search_documents
  - On This Mac
  - Nemotron
  - MiniLM
  - pgvector
  - Qdrant
  - private folders
  - document citations
---

# Search a person's documents

- Turn on **Settings → Accounts → Require Sign-In** and enable a human account. In **Settings → Documents**, choose one backend, enter any connection details and select **Enable Search**.
- **On This Mac** is the default. It uses Nemotron 3.5 Embed 1B (3.1 GB) for text, images and scanned PDF pages. **PostgreSQL + pgvector** and **Qdrant** 1.20 or later use Nemotron 3 Embed 1B (2.3 GB) for text. PostgreSQL needs permission to create schemas. Allow network access to download a missing model.
- Check **Active** and **Embedding model** before suggesting a change. Older indexes can still use MiniLM. **Rebuild and Activate** applies the selected backend and its model only after a successful rebuild.
- Under **Private Folders**, select the **Pico user** and choose **Link Folder…** to index an existing folder for that account. Pico also syncs the account's personal folder. Wait for **Folder sync is up to date.**
- Sign in as the same person and ask a tool-capable model to search for a passage and cite its file. The read-only `search_documents` tool returns matching passages with source paths and available page, sheet, or slide references. Each request searches the signed-in person's index. Pass a passage's `document_id` to search only that file, or omit it to search everything.
- If the role uses a **Custom** policy, allow **Search Documents** in **Settings → Tools → Server Tools → Role permissions** after enabling the database. The **Read-only tools** policy includes it.

[Search Your Documents](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/documents/search-your-documents.md)
