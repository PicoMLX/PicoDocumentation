---
title: Search Your Documents
sidebar_position: 1
description: Set up private document search in Pico AI Server. Pico indexes each person's My Documents folder and any folders you link on this Mac, keeps shared libraries scoped to the people you choose, and lets a model answer from them with citations.
---

Pico AI Server builds a private search index from files on the server Mac and
lets a tool-capable model answer from them with citations. Pico creates the
embeddings on the Mac that processes the documents and keeps each person's files
private to that person. Shared libraries are visible only to the people you
choose.

Each private folder and each shared library has its own index. Pico uses the
**Nemotron 3.5 Embed 1B** model (3.1 GB) to index text, images, and scanned PDF
pages. For image results, use a vision-capable chat model to inspect charts;
text-only models receive the recognized text.

## Before you start

Turn on **Require Sign-In** in **Settings → Accounts** and add at least one
person. Document search is per-person, so it stays off until an eligible account
exists. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).

If the embedding model is not installed yet, allow network access so Pico can
download it on first use.

## Turn on document search

1. Open **Settings** and select the **Documents** tab.
2. In **Document Libraries**, leave **Process documents on** set to **This Mac**.
3. Choose **Enable Search…** and confirm **Build Index**. Pico downloads Nemotron
   3.5 Embed 1B (3.1 GB) if needed and builds the index from every enabled
   library. Original files stay in their folders.
4. When the build finishes, the **Search** row changes from **Off** to **On This
   Mac**.

If **Enable Search…** is disabled, accounts are off or no eligible person exists
yet — Pico shows "Enable Pico accounts and add a user to set up document search."
Add a person in the **Accounts** tab and return here.

### Rebuild or rescan

- Choose **Rescan** to pick up new, changed, and deleted files. Pico reconciles
  each library on its own schedule, so a manual rescan is rarely needed.
- Choose **Rebuild Index…** to discard the current index and build a fresh one
  from the same source folders.
- Choose **Turn Off…** and confirm **Turn Off** to stop document search. Pico
  removes the search index and keeps the original files.

## Link a person's folders

Each eligible person gets a **My Documents** folder that Pico indexes
automatically. You can also link read-only folders that already hold their
documents.

1. In the **Documents** tab, under **Private Folders**, choose the person in the
   **Pico user** picker.
2. The **My Documents** row has **Show in Finder**. Pico indexes supported files
   in this folder; the rest of the person's personal folder stays outside search.
3. To add an existing folder, choose **Link Folder…** and pick it. Pico indexes
   it in place and leaves the source files alone.
4. To stop indexing a linked folder, choose **Unlink** next to it.
5. To hide a person's folders from search without unlinking, choose **Pause
   Search**; choose **Resume and Rescan** to bring them back after a successful
   scan.

Each folder shows its own status line:

| Status | Meaning |
| --- | --- |
| **Waiting for the first folder scan…** | The first pass has not finished yet. |
| **Last scan _date_ · Indexed _n_ · Removed _n_** | The scan finished and the index is current. |
| **Updating…** | Pico is reconciling changed files. |
| **Some files couldn't be indexed. Check folder access and available storage.** | Pico could not read some files or ran low on storage. |
| **Paused. Search will resume after a successful rescan.** | Search is paused for this library. |

## Share a library with other people

A shared library indexes one folder and makes it searchable for the people you
choose. Unlike a private folder, its contents are visible to everyone in the
library's audience.

1. Under **Shared Libraries**, choose **Add Shared Library…**.
2. Enter a **Library name** and choose a folder with **Choose Folder…**.
3. Under **Who can search**, set **Access**:
   - **Selected people** — pick each account that may search the library.
   - **Administrators** — only current and future Pico administrators.
   - **Everyone signed in** — everyone, including people who join later.
     Automated accounts have no access.
4. Choose **Share Library**.

To change a library later, choose **Edit Access…**. To take it down, choose
**Remove…** and confirm — Pico removes the search index and keeps all original
files. Use **Pause Search** before you remove sensitive files from the folder,
and **Resume and Rescan** only after you finish editing; during an update, search
may still show text from the previous version.

:::caution
Everyone in a library's audience can read evidence from every supported file in
the folder, including files you add later. Pico does not apply per-file
permissions. Review the folder for sensitive files — and for documents that carry
misleading instructions — before you share it.
:::

## Process documents on a separate Mac

The **Process documents on** picker can send indexing and search to a paired
**document Mac** instead of the server Mac. This keeps embedding and file
processing off the Mac that serves models. Pair the Mac first under **Settings →
Server → Connected Macs**; the picker then offers it as **Document Mac** followed
by a short identifier. A shared library can also host its folder on the document
Mac — choose its location in the **Add Shared Library…** sheet.

Switching the processor rebuilds the index on the destination: the button reads
**Switch to Document Mac…** or **Return to This Mac…**, and search is unavailable
until the build finishes. Pairing a document Mac and running a
[Mac Cluster](../networking/set-up-a-mac-cluster.md) are mutually exclusive.

:::caution
The document Mac stores extracted text, recognized text from images, embeddings,
and citation details for the approved folders, including private libraries.
Anyone with administrative or disk access to that Mac may be able to read this
data. Pair only a Mac you trust.
:::

## Search from chat

Once the index is active, a tool-capable model can call **Search Documents**
(`search_documents`) to find passages in the signed-in person's files and the
shared libraries they can access. The **Read-only tools** policy includes it. For
a **Custom** policy, open **Settings → Tools → Server Tools → Role permissions**
and allow **Search Documents**. See
[Accounts and Tool Permissions](../accounts-and-tool-permissions.md#limit-tools-by-role).

### Try it now

1. Save a text file named `onboarding.txt` containing "The first-day checklist
   starts with collecting a violet badge" in your **My Documents** folder or a
   linked folder. Wait until the folder's status line reads **Last scan … ·
   Indexed …**.
2. Open the [Web Chat](../webui/use-the-webui.md), signed in as that person, and
   select a tool-capable model.
3. Ask a question whose answer is in that file, for example:

   > Search my documents for the first-day checklist. What should I collect? Cite the file.

### Verify it worked

- The answer identifies a violet badge and cites `onboarding.txt`. Results from
  formatted files can also include a page range, sheet name, or slide number.
- Signed in as a **different** person, the same question cannot reach the first
  person's files. Each private index is owned by one person.

## Interpret a search result

A `search_documents` call takes a `query` of 1–2,000 characters and an optional
`limit` of 1–20 passages. The default is 1 for an image-capable index and 8 for a
text-only index. To follow up on a single file, pass its `document_id` — the value
returned with an earlier passage — to restrict the search to that file. Omit it to
search everything the signed-in person can reach. For example, a client inspecting
the tool call might see these arguments:

```json
{"query": "first-day checklist", "limit": 3}
```

The result is an object with a `passages` array, an optional `instructions`
string that asks the model to cite each passage it uses, and an `incomplete`
flag that is `true` when Pico could not read part of an authorized library.

Each passage carries:

| Field | Meaning |
| --- | --- |
| `text` | The extracted passage. |
| `document_id` | The file's identifier. Pass it back as `document_id` to search only that file. |
| `citation` | A ready-to-quote reference, such as `[Handbook/policies.pdf, page 4]`. |
| `library` | The private or shared library the passage came from. |
| `source` | The folder's name, shown as `library / folder` when the folder's alias differs from the library name. |
| `path` | The file's path relative to its folder. |
| `section`, `first_page`, `last_page`, `sheet`, `slide` | Present for formatted files, to locate the passage in the original. |

When a file is being re-indexed after an edit, the passage comes from the earlier
version and is marked so the model and the reader can tell. The `updating` field
is `true`, and the `text` and `citation` are prefixed with `[earlier version ·
updating]`. If the replacement failed, `update_failed` is `true` and the prefix
reads `[Outdated · update failed]`. In both cases `indexed_at` gives the date the
shown version was indexed.

## Troubleshooting

- **Symptom:** The **Document Libraries** section says "Document search needs
  attention."
  **Cause:** The index, available storage, or the embedding model on the
  processing Mac is unavailable.
  **Fix:** Check free storage and that Nemotron 3.5 Embed 1B is installed on the
  Mac that processes documents, then rescan.
- **Symptom:** **Enable Search…** is disabled.
  **Cause:** **Require Sign-In** is off, or no eligible person exists.
  **Fix:** Turn on **Require Sign-In** and add a person in the **Accounts** tab.
- **Symptom:** A folder shows "Some files couldn't be indexed."
  **Cause:** Pico could not read some files or ran low on storage while scanning.
  **Fix:** Check folder access and available storage, then wait for the next scan
  or choose **Rescan**.
- **Symptom:** "Document search is unavailable. Reconnect or rebuild on this Mac."
  **Cause:** The index was built on a document Mac that is not reachable.
  **Fix:** Choose **Connected Macs…** to reconnect the document Mac, or switch
  **Process documents on** back to **This Mac** and rebuild.
- **Symptom:** The model never searches documents.
  **Cause:** The model isn't tool-capable, the caller's role excludes the tool,
  or that person has no indexed folders.
  **Fix:** Use a tool-capable model, allow the tool for the role, and confirm the
  person's folder status is current.

## Next steps

- [Accounts and Tool Permissions](../accounts-and-tool-permissions.md)
- [Enable Built-in Tools](../enable-built-in-tools.md)
- [Use the WebUI](../webui/use-the-webui.md)
