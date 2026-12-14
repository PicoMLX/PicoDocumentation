---
title: Search Your Documents
sidebar_position: 1
description: Set up private document search in Pico AI Server with a PostgreSQL or Qdrant database, link each account's folders, and let a model answer from them with citations.
---

Connect a database to let people ask questions about their own documents in Web Chat. Pico extracts passages from each person's files and stores the passages, citations, and embeddings in the database you choose. The model searches the signed-in person's index. Each result names the file and, when available, the page, sheet, or slide.

## Before you start

- Turn on **Require Sign-In** in **Settings → Accounts** and add at least one
  person. Document search is per account, so it needs accounts. See
  [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).
- Have a vector database ready. Pico supports one active connection at a time,
  either **PostgreSQL with the pgvector extension** or **Qdrant 1.20 or later**.
- Pico embeds your files on this Mac with a local embedding model. New indexes use **Nemotron 3 Embed 1B**. The first time, Pico downloads about 2.3 GB if the model isn't installed, so allow network access for that download. A library you built earlier with the previous MiniLM model (`mlx-community/all-MiniLM-L6-v2-bf16`) keeps working with its original settings until you rebuild it.

## Connect a database

1. Open **Settings** and select the **Documents** tab.
2. In **Document Database**, choose a **Backend**.
3. Fill in the connection fields for that backend:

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

To switch backends later, change the fields and choose **Rebuild and Activate**.
Pico stages the new index from disk before switching, and keeps the current one
if the switch fails. To stop document search entirely, choose **Turn Off…** and
confirm.

If a library still uses the older MiniLM model, the **Documents** tab prompts
you to **Rebuild to switch to Nemotron 3 Embed 1B. Your current index stays
available until the rebuild succeeds.** Choose **Rebuild and Activate** to move
that library to the new model. Pico never upgrades an existing library on its
own — rebuilding is the only time the embedding model changes.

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

A `search_documents` call takes a `query` of 1–2,000 characters and an optional `limit` of 1–20 passages. The default limit is 8. For example, a client inspecting the tool call might see these arguments:

```json
{"query": "first-day checklist", "limit": 3}
```

The result's `passages` array contains the extracted `text`, the folder's `source` name, and the file's relative `path`. A formatted document can also supply `section`, `first_page`, `last_page`, `sheet`, or `slide`. Use those fields to check a citation against the original.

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
