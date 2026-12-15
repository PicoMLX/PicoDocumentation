---
title: Search Your Documents
sidebar_position: 1
description: Set up private document search in Pico AI Server on this Mac or with a PostgreSQL or Qdrant database, link each account's folders, and let a model answer from them with citations.
---

Use **On This Mac** to search private files without setting up a database server. You can also store the index in PostgreSQL or Qdrant. Pico creates embeddings on the server Mac and searches only the signed-in person's index.

## Before you start

Turn on **Require Sign-In** in **Settings → Accounts** and add at least one person. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).

Choose one backend for the server. If the embedding model is missing, allow network access for the initial download.

| Backend | Model for new indexes | Download | Content |
| --- | --- | --- | --- |
| **On This Mac** (default) | Nemotron 3.5 Embed 1B | 3.1 GB | Text, images, and scanned PDF pages |
| **PostgreSQL + pgvector** or **Qdrant** 1.20 or later | Nemotron 3 Embed 1B | 2.3 GB | Text |

For local image results, use a vision-capable chat model to inspect charts. Text models receive recognized text.

## Connect a database

1. Open **Settings** and select the **Documents** tab.
2. In **Document Database**, choose a **Backend**.
3. Fill in the connection fields for that backend:

   **On This Mac**
   - No connection fields. Pico stores the search index on the server Mac, and
     each account keeps a private index. This is the default for a new setup.

   **PostgreSQL + pgvector**
   - **Host**, **Port**, **Database**, **Database user**, and **Password**.
   - **Allow a connection without TLS on this Mac** — only for a loopback
     database on the same Mac.
   - Enable the `pgvector` extension in that database first, and give the
     database user permission to create schemas.

   **Qdrant**
   - Enter the **REST endpoint** and the **API key** if your database requires one. Remote endpoints require HTTPS. A database on the same Mac can use a loopback address such as `http://127.0.0.1:6333`.

4. Choose **Enable Search**. Pico builds the initial index and activates the connection when it succeeds.
   The **Active** row changes from **Off** to the backend name.

If **Enable Search** is disabled, accounts are off or no eligible person exists
yet — Pico shows "Enable Pico accounts and add a user to set up private document
search." Add a person in the **Accounts** tab and return here.

### Rebuild an existing index

Check **Active** and **Embedding model** in **Settings → Documents**. An existing index keeps its original model, including MiniLM, until you rebuild it.

1. Choose the backend you want and check its connection settings.
2. Choose **Rebuild and Activate**. The existing index stays available while Pico builds its replacement.
3. Once the rebuild succeeds, check **Active** and **Embedding model** against the table above. If the rebuild fails, Pico keeps the previous index.

To stop document search, choose **Turn Off…** and confirm.

## Link a person's folders

Each eligible person gets a **personal folder** that Pico syncs automatically.
You can also link read-only folders that already hold their documents.

1. In the **Documents** tab, under **Private Folders**, choose the person in the
   **Pico user** picker.
2. The **Personal folder** row shows **Synced automatically** — files there are
   indexed without any extra step.
3. To add an existing folder, choose **Link Folder…** and pick it. Pico indexes
   it read-only and leaves the source files in place.
4. To stop indexing a linked folder, choose **Unlink** next to it.

Pico reconciles each folder on its own: it indexes new and changed files and
drops deleted ones. The status line reads **Waiting for the first folder scan…**
until the first pass finishes, then **Folder sync is up to date.** Oversize or
unsupported files are skipped.

## Search from chat

Once the index is active, a tool-capable model can call **Search Documents** (`search_documents`) to find passages in the signed-in person's files. The **Read-only tools** policy includes it. For a **Custom** policy, open **Settings → Tools → Server Tools → Role permissions** and allow **Search Documents** after configuring the database. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md#limit-tools-by-role).

### Try it now

1. Save a text file named `onboarding.txt` containing “The first-day checklist starts with collecting a violet badge” in your personal or linked folder. Wait for **Folder sync is up to date.**
2. Open the [Web Chat](../webui/use-the-webui.md), signed in as that person, and
   select a tool-capable model.
3. Ask a question whose answer is in that file, for example:

   > Search my documents for the first-day checklist. What should I collect? Cite the file.

### Verify it worked

- The answer identifies a violet badge and cites `onboarding.txt`. Results from formatted files can also include a page range, sheet name, or slide number.
- Signed in as a **different** person, the same question cannot reach the first
  person's files. Each index is private to its owner.

## Interpret a search result

A `search_documents` call takes a `query` of 1–2,000 characters and an optional `limit` of 1–20 passages. The default is 1 for an image-capable index and 8 for a text-only index. To follow up on a single file, pass its `document_id` — the value returned with an earlier passage — to restrict the search to that file. Omit it to search all of the signed-in person's documents. For example, a client inspecting the tool call might see these arguments:

```json
{"query": "first-day checklist", "limit": 3}
```

The result's `passages` array contains the extracted `text`, a `document_id` for the file, the folder's `source` name, and the file's relative `path`. A formatted document can also supply `section`, `first_page`, `last_page`, `sheet`, or `slide`. Use those fields to check a citation against the original.

## Troubleshooting

- **Symptom:** The **Documents** tab says "Document search needs attention."
  **Cause:** The active database connection or the local embedding model is
  unavailable.
  **Fix:** Check that the database is reachable with the connection details you
  entered, and that the embedding model is installed.
- **Symptom:** **Enable Search** is disabled.
  **Cause:** **Require Sign-In** is off, or no eligible person exists.
  **Fix:** Turn on **Require Sign-In** and add a person in the **Accounts** tab.
- **Symptom:** A person's folder shows "Some files couldn't be indexed."
  **Cause:** Pico could not read some files or reach the database while scanning.
  **Fix:** Check folder access and the database connection, then wait for the
  next scan.
- **Symptom:** The model never searches documents.
  **Cause:** The model isn't tool-capable, the caller's role excludes the tool,
  or that person has no synced folders.
  **Fix:** Use a tool-capable model, allow the tool for the role, and confirm the
  person's folder sync is up to date.

## Next steps

- [Accounts and Tool Permissions](../accounts-and-tool-permissions.md)
- [Enable Built-in Tools](../enable-built-in-tools.md)
- [Use the WebUI](../webui/use-the-webui.md)
