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

- Turn on **Settings → Accounts → Require Sign-In** and enable a human account with an API key. In **Settings → Documents**, select **PostgreSQL + pgvector** with permission to create schemas, or **Qdrant** 1.20 or later. Enter the connection details and choose **Enable Search**. New indexes embed on this Mac with **Nemotron 3 Embed 1B** (about a 2.3 GB download if it isn't installed). A library built earlier with the previous MiniLM model keeps its original settings until you choose **Rebuild and Activate**, which moves it to Nemotron 3 Embed 1B.
- Under **Private Folders**, select the **Pico user** and choose **Link Folder…** to index an existing folder for that account. Pico also syncs the account's personal folder. Wait for **Folder sync is up to date.**
- Sign in as the same person and ask a tool-capable model to search for a passage and cite its file. The read-only `search_documents` tool returns matching passages with source paths and available page, sheet, or slide references. Each request searches the signed-in person's index.
- If the role uses a **Custom** policy, allow **Search Documents** in **Settings → Tools → Server Tools → Role permissions** after enabling the database. The **Read-only tools** policy includes it.

[Search Your Documents](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/documents/search-your-documents.md)
