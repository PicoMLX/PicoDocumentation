---
title: Search Your Documents
sidebar_position: 1
description: Search private folders and shared libraries in Web Chat, check citations, and try a more thorough search for one answer.
---

Ask Pico to find a detail in your files and cite its source. If your administrator has already set up your document libraries, [try a search in Web Chat](#search-from-chat).

## Before you start

On the server Mac, require sign-in (**Settings → Server → Allow Access For → Only People You Invite**) and add at least one person. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).

Pico uses Nemotron 3.5 Embed 1B (3.1 GB) to index text, images, and scanned pages. The Mac that builds the index needs internet access for the initial model download. To inspect charts, choose a vision-capable chat model. Text models receive recognized text.

## Enable document search {#connect-a-database}

1. Open **Settings → Documents**. Under **Document Libraries**, set **Process documents on** to **This Mac**.
2. Choose **Enable Search…**, review the confirmation, and choose **Build Index**.
3. Wait for **Search** to show **On This Mac**. Pico leaves the original files in their folders.

### Process documents on a separate Mac

Choose a Mac you trust. Pairing alone sends no documents. When you activate search on the document Mac, it receives files from enabled libraries, future changes, and search queries. It stores extracted text, embeddings, and citation details. Anyone with administrative or disk access to that Mac may be able to read this data. Disconnecting while offline can leave indexed data on that Mac.

1. On both Macs, open **Settings → Server → Connected Macs**. The Mac offering document processing must first leave any [Mac Cluster](../networking/set-up-a-mac-cluster.md).
2. On the document Mac, choose **Offer Document Processing…**, then **Allow and Show Pairing Key**.
3. On the server Mac, choose **Find Document Mac**, select the other Mac, enter its pairing key, and choose **Pair**.
4. In **Settings → Documents**, select the paired Mac under **Process documents on**, choose **Switch to Document Mac…**, then confirm with **Build Index**. Once the build succeeds, check that the **Search** row shows the document Mac.

### Rebuild an existing index

To check for file changes, choose **Rescan**. To build a replacement index on the active Mac, choose **Rebuild Index…**, then **Build Index**.

To stop document search, choose **Turn Off…** and confirm.

## Link a person's folders

Each person has one private library. Its index covers **My Documents** and any additional folders you link for that person. The rest of their personal folder stays outside search.

1. In **Settings → Documents**, under **Personal Folders**, choose the person in the
   **Pico user** picker.
2. Next to **My Documents**, choose **Show in Finder** to open the folder Pico indexes automatically.
3. To add an existing folder, choose **Link Folder…** and pick it. Pico indexes
   it read-only and leaves the source files in place.
4. To stop indexing a linked folder, choose **Unlink** next to it.

Pico indexes new and changed files and removes deleted files from search. Each private or shared library has its own scan status.

| Status | What to check |
| --- | --- |
| **Waiting for the first folder scan…** | Wait for the first scan to finish before testing a search. |
| **Updating…** | Search may still return the previous version of a file. |
| **Last scan** | Check the scan time and the **Indexed** and **Removed** counts. |
| **Some files couldn’t be indexed.** | Check folder access and available storage, then choose **Rescan**. |
| **Paused.** | Choose **Resume and Rescan** when ready. The whole library stays hidden until the scan succeeds. |

## Share a folder

Everyone you select can search all supported files in the folder, including future additions. Pico does not apply individual file permissions. Review the folder for sensitive files and misleading instructions before you share it.

1. Under **Shared Libraries**, choose **Add Shared Library…**.
2. For a folder on the server Mac, click **Choose Folder…**, select the folder, and check **Library name**. If a document Mac processes the files, confirm that Pico can send it files and future changes. To use a folder offered by the document Mac instead, select that Mac under **Folder location** and choose the folder.
3. Under **Who can search**, set **Access** to **Selected people** and select the people who need access. **Administrators** includes future administrators. **Everyone signed in** includes people who join later. Automated accounts have no access.
4. Choose **Share Library** and check the audience listed under the library name.

Choose **Edit Access…** to change the audience. Choose **Remove…** and confirm to remove a library and keep its original files.

Before removing sensitive content, choose **Pause Search**. For a private library, this hides **My Documents** and all linked folders together. After editing, choose **Resume and Rescan**. Previously saved answers stay in chat history.

## Search from chat

Once the index is active, a tool-capable model can use **Search Documents** (`search_documents`) to find passages in your private folders and libraries shared with you. The **Read-only actions** policy includes it. For a **Selected actions** policy, open **Settings → Tools → Allowed Actions** and allow **Search Documents**. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md#limit-tools-by-role).

### Try it now

1. Save a text file named `onboarding.txt` containing “The first-day checklist starts with collecting a violet badge” in **My Documents**. Wait for **Last scan** to update.
2. Sign in to [Web Chat](../webui/use-the-webui.md) as the person who owns the folder.
3. Select the model name in the composer. Under **Search** or **Document search**, choose **Quick** for this lookup.
4. Send this question.

   > Search my documents for the first-day checklist. What should I collect? Cite the file.

### Verify it worked

Check that the answer identifies a violet badge and lists `onboarding.txt` below the reply. For longer documents, the citation can include a page or section. Check that location in the original file to verify the answer.

To check access, sign in as a different person and repeat the question in a new chat. The other person’s search should exclude your private copy of `onboarding.txt`.

If **Search deeper** appears, choose it to try a more thorough search for that question. Use **Previous version** to return to the original answer. The chat stays on **Quick**. Choose **Auto** to let Pico decide how far to search for future questions. See [Choose how Pico answers](../webui/use-the-webui.md#choose-how-pico-answers).

## Interpret a search result

A `search_documents` call takes a `query` of 1–2,000 characters and an optional `limit` of 1–20 passages. Omit `limit` to let Pico select passages automatically. To restrict a follow-up search to one file, pass the `document_id` from an earlier passage. This example asks for up to three passages.

```json
{"query": "first-day checklist", "limit": 3}
```

The tool returns a `passages` array and may include `instructions` for citing the passages that support the answer. If `incomplete` is `true`, the search returned partial results or left a reference or version conflict unresolved.

| Passage field | Meaning |
| --- | --- |
| `text` | The extracted passage. |
| `document_id` | The file identifier, when available. Use it to narrow a follow-up search. |
| `citation` | A reference to the passage. Pico may use a short citation label. |
| `library`, `source`, `path` | The library name, folder name, and relative file path. If the folder alias differs from the library name, `source` shows `library / alias`. |
| `section`, `first_page`, `last_page`, `sheet`, `slide` | Locations you can check in the original file, when available. |

If `updating` is `true`, the passage comes from an earlier version. Both the text and citation carry a warning. If `update_failed` is also `true`, Pico couldn’t index the replacement. When available, `indexed_at` tells you when Pico indexed the version shown. If `version_warning` is `true`, check the original for outdated or conflicting information.

## Troubleshooting

- **Enable Search…** is disabled. Require sign-in (**Settings → Server → Allow Access For → Only People You Invite**) and confirm at least one person has an enabled account. If you selected a document Mac, check that it’s online.
- **Document search needs attention.** Check the index, available storage, and embedding model on the Mac shown in the **Search** row.
- **Document search is unavailable.** If the active document Mac is offline, choose **Retry Connection** when available or open **Connected Macs…** to check the pairing. To rebuild locally, set **Process documents on** to **This Mac**, choose **Return to This Mac…**, then **Build Index**. If the document Mac hosts shared folders, remove those libraries before switching. Mount the folders on the server Mac and add them again with the intended access.
- **Some files couldn’t be indexed.** Check folder access and available storage, then choose **Rescan**. Look for an updated **Last scan** time.
- **The model never searches documents.** Choose a tool-capable model, check [the chat’s tool settings](../webui/use-the-webui.md#troubleshooting), and confirm the folder has finished scanning. Ask the model explicitly to search your documents.

## Next steps

- [Accounts and Tool Permissions](../accounts-and-tool-permissions.md)
- [Enable Built-in Tools](../enable-built-in-tools.md)
- [Use the WebUI](../webui/use-the-webui.md)
