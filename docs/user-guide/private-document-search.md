---
title: Private Document Search
sidebar_position: 5
description: Set up per-account private document search so a model can find passages in each signed-in user's own files and cite the exact page, sheet, or slide.
---

Private document search lets a signed-in user ask a tool-capable model about their own files. When you turn it on, Pico AI Server indexes each account's documents into a vector database, and the model can call the **`search_documents`** tool during a chat to pull back matching passages with citations — the source file, its relative path, and the page, sheet, or slide the passage came from.

Every index is **owner-scoped**. Each signed-in account has its own documents, and one account's search never returns another account's files. For that reason document search requires sign-in: an anonymous caller has no account to own an index.

This page is for the admin running the server. It covers the database setup, linking folders for each person, and how the search tool reaches chat and MCP clients.

## Requirements

Before you start, confirm all of the following:

- A version of Pico AI Server whose **Settings** window includes the **Documents** tab.
- **Require Sign-In** turned on, with at least one human account that has signed in. See [Accounts and Tool Permissions](./accounts-and-tool-permissions.md). The built-in anonymous user and non-human (agent) accounts cannot own a document index.
- A running document database that Pico can reach: either **PostgreSQL** with the **pgvector** extension, or **Qdrant** 1.20 or later.
- The **all-MiniLM-L6-v2** embedding model available in your local model library. Pico uses it to embed every passage. Download it from the **Models** tab if it is missing.
- A tool-capable model for using the search in chat.

## Set up the document database

Pico keeps one active database connection at a time and stores its credential in the macOS Keychain.

1. Open **Settings** in Pico AI Server and select the **Documents** tab.
2. Under **Document Database**, choose a **Backend**: **PostgreSQL + pgvector** or **Qdrant**.
3. Fill in the connection fields for the backend you chose.

   For **PostgreSQL + pgvector**:

   - **Host** (default `127.0.0.1`), **Port** (default `5432`), **Database**, and **Database user**.
   - **Password** for that user.
   - **Allow a connection without TLS on this Mac** — leave this off unless the database is on the same Mac over loopback.

   Enable the `pgvector` extension in the database and give the database user permission to create schemas. Pico creates its own schema for each account's index.

   For **Qdrant**:

   - **REST endpoint** (default `http://127.0.0.1:6333`).
   - **API key**.

4. Click **Enable Search**. The button reads **Rebuild and Activate** once a backend is already active; use it to switch backends or change the connection. A switch stages a fresh index on disk first and keeps the current backend running if the new one fails, so a bad connection never leaves you with no search.
5. Confirm that **Active** at the top of the section names your backend instead of **Off**.

To turn document search off, click **Turn Off…** and confirm. This stops indexing and removes the search tool from chat and MCP.

## Link folders for each person

Each account's index covers that person's automatically synced personal folder plus any read-only folders you link for them.

1. In the **Private Folders** section, choose a person under **Pico user**. Only accounts eligible to own an index appear here.
2. The person's **Personal folder** is listed as **Synced automatically**. Pico reconciles it on its own — you do not link it.
3. To add another folder, click **Link Folder…** and choose a readable folder. Pico reads linked folders **read-only** and never writes to them.
4. To remove a linked folder, click **Unlink** next to its name. This drops its documents from the index.

Pico keeps each index in step with the folders on its own: it adds new files, re-indexes edited ones, and removes deleted ones as it scans.

A folder must be readable, outside Pico's own data directory, and not already linked. If you pick one that isn't, Pico reports the problem and leaves the index unchanged.

### Read the folder status

Under the folder list, Pico shows where the current person's sync stands:

- **Folder sync is up to date.** — every linked source has been indexed.
- **Waiting for the first folder scan…** — the index is still being built.
- **Some files couldn't be indexed. Check folder access and the database connection.** — at least one file failed; the rest are still searchable.

## What Pico indexes

Pico extracts text from each file through [PicoDocs](https://github.com/PicoMLX/PicoDocs), the same engine behind Pico's document handling, and keeps the structure so it can cite a location. Indexed formats include PDF, Word (DOCX), Excel (XLSX), PowerPoint (PPTX), Pages, Numbers, Keynote, EPUB, RTF, HTML, CSV, Markdown, and plain text.

Pico skips files it cannot treat as documents — audio and video, disk images, and other non-document types — and any file larger than 64 MiB. Only files on a local volume are indexed.

A file's passages become searchable once Pico has finished reading and embedding it. While a file is still being indexed, it does not appear in results.

## Search documents in chat

Once document search is active, a signed-in user with a tool-capable model can ask about their own files, and Pico offers the model the **`search_documents`** tool for that account. The tool is **read-only**, so it runs without an approval prompt.

Ask a question that depends on the user's documents, for example:

> What does my lease say about subletting?

The model calls `search_documents`, and its answer draws on the matching passages. Because each passage carries a citation, the model can name the source file and the exact page, sheet, or slide.

Search is **hybrid**: Pico combines keyword (BM25) and meaning-based (dense vector) ranking in one request, so both an exact phrase and a paraphrase can surface the right passage.

### Gate the tool by role

`search_documents` follows the same role permissions as every other tool. It appears in **Settings → Tools → Role permissions** only while document search is configured. Because the tool only reads, both **All enabled tools** and **Read-only tools** keep it available to a role. To withhold it from a role, build a **Custom** policy for that role that leaves `search_documents` out. See [Accounts and Tool Permissions](./accounts-and-tool-permissions.md).

## Use the tool over MCP

When document search is configured, Pico advertises `search_documents` to the signed-in account's MCP clients at the `/mcp` endpoint, alongside the other enabled tools. A client always searches as the account it signed in as.

The tool takes a `query` (1–2000 characters) and an optional `limit` (1–20, default 8). It returns a list of passages, each with these fields:

- `text` — the matching passage.
- `source` — the name of the linked source (for the automatically synced folder, `personal`).
- `path` — the file's path relative to its source.
- `section` — the section title, when the document has one.
- `first_page` / `last_page` — the page range, for paginated documents.
- `sheet` — the worksheet name, for spreadsheets.
- `slide` — the slide number, for presentations.

Fields that don't apply to a given document are omitted.

## Verify it worked

1. In the **Documents** tab, confirm **Active** names your backend and the current person shows **Folder sync is up to date.**
2. Sign in as that person from a client with a tool-capable model, and ask a question that only their documents can answer.
3. Confirm the answer cites a real file from that account, with a page, sheet, or slide where the format has one.
4. Sign in as a different account and ask the same question. The first account's documents do not appear in the second account's results.

## Troubleshooting

- **Symptom:** **Enable Search** is disabled, with the note "Enable Pico accounts and add a user to set up private document search."
  **Likely cause:** **Require Sign-In** is off, or no eligible human account has been added.
  **Fix:** Turn on **Require Sign-In** in the **Accounts** tab and add at least one person, then return to the **Documents** tab.

- **Symptom:** The section reports "Document search needs attention. Check the active database connection and local embedding model."
  **Likely cause:** Pico can't reach the database, or the **all-MiniLM-L6-v2** model isn't in the local library.
  **Fix:** Confirm the database is running and the connection fields are correct, and download **all-MiniLM-L6-v2** from the **Models** tab.

- **Symptom:** A person's folder shows "Some files couldn't be indexed."
  **Likely cause:** One or more files are unreadable, or the database rejected a write.
  **Fix:** Check that the linked folder and its files are readable, and that the database connection is healthy. The files that did index stay searchable.

- **Symptom:** The model never calls `search_documents`, or a client doesn't list it.
  **Likely cause:** The caller signed in with an anonymous or non-human account, the caller's role withholds the tool, or document search isn't active.
  **Fix:** Sign in as an eligible human account, confirm the role's policy allows the tool in **Tools → Role permissions**, and confirm **Active** in the **Documents** tab.

## Privacy and LAN access

Document search answers from each person's own files, and the results travel the same path as the rest of a chat. If you expose Pico AI Server over your local network without TLS, a `search_documents` result crosses the LAN unencrypted, just as chat does. Share the server only on networks you trust, and keep **Require Sign-In** on so only the owner of an index can search it. See [Accounts and Tool Permissions](./accounts-and-tool-permissions.md).

## Next steps

- [Accounts and Tool Permissions](./accounts-and-tool-permissions.md) — require sign-in and limit tools by role.
- [Enable Built-in Tools](./enable-built-in-tools.md) — manage the rest of Pico's tools.
- [Configure Settings](./getting-started/configure-settings.md) — what each Settings tab controls.
