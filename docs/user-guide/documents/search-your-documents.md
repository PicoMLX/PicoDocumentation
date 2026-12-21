---
title: Search Your Documents
sidebar_position: 1
description: Search private folders and shared libraries in Web Chat, check citations, and try a more thorough search for one answer.
---

Ask Pico to find a detail in your files and cite its source. If your administrator has already set up your document libraries, [try a search in Web Chat](#search-from-chat).

## Before you start

On the server Mac, turn on **Require Sign-In** in **Settings → Accounts** and add at least one person. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).

Pico uses Nemotron 3.5 Embed 1B (3.1 GB) to index text, images, and scanned pages. The Mac that builds the index needs internet access for the initial model download. To inspect charts, choose a vision-capable chat model. Text models receive recognized text.

## Enable document search {#connect-a-database}

1. Open **Settings → Documents**. Under **Document Libraries**, set **Process documents on** to **This Mac**.
2. Choose **Enable Search…**, review the confirmation, and choose **Build Index**.
3. Wait for **Search** to show **On This Mac**. Pico leaves the original files in their folders.

You can also use a paired document Mac. Choose a Mac you trust. It receives files from enabled libraries, future changes, and search queries. It stores extracted text, embeddings, and citation details. Anyone with administrative or disk access to that Mac may be able to read this data.

To move processing to a paired Mac, select it under **Process documents on**, choose **Switch to Document Mac…**, then confirm with **Build Index**. Check the **Search** row to see which Mac is active.

### Rebuild an existing index

To check for file changes, choose **Rescan**. To build a replacement index on the active Mac, choose **Rebuild Index…**, then **Build Index**.

To stop document search, choose **Turn Off…** and confirm.

## Link a person's folders

Pico indexes each person's **My Documents** folder and any additional folders you link for them. The rest of their personal folder stays outside search.

1. In the **Documents** tab, under **Private Folders**, choose the person in the
   **Pico user** picker.
2. Next to **My Documents**, choose **Show in Finder** to open the folder Pico indexes automatically.
3. To add an existing folder, choose **Link Folder…** and pick it. Pico indexes
   it read-only and leaves the source files in place.
4. To stop indexing a linked folder, choose **Unlink** next to it.

Pico indexes new and changed files and removes deleted files from search. Check **Last scan** for the scan time and the number of files indexed or removed.

## Share a folder

Everyone you select can search all supported files in the folder, including future additions. Pico does not apply individual file permissions. Review the folder before you share it.

1. Under **Shared Libraries**, choose **Add Shared Library…**.
2. Click **Choose Folder…**, select the folder, and check **Library name**.
3. Under **Who can search**, choose **Selected people** and select the people who need access. You can also choose **Administrators** or **Everyone signed in**.
4. Choose **Share Library** and check the audience listed under the library name.

While a file is updating, search can return its previous version. Before removing sensitive content, choose **Pause Search**. After editing, choose **Resume and Rescan**. Previously saved answers stay in chat history.

## Search from chat

Once the index is active, a tool-capable model can use **Search Documents** (`search_documents`) to find passages in your private folders and libraries shared with you. The **Read-only tools** policy includes it. For a **Custom** policy, open **Settings → Tools → Server Tools → Role permissions** and allow **Search Documents**. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md#limit-tools-by-role).

### Try it now

1. Save a text file named `onboarding.txt` containing “The first-day checklist starts with collecting a violet badge” in **My Documents**. Wait for **Last scan** to update.
2. Sign in to [Web Chat](../webui/use-the-webui.md) as the person who owns the folder.
3. Select the model name in the composer. Under **Search** or **Document search**, choose **Quick** for this lookup.
4. Send this question.

   > Search my documents for the first-day checklist. What should I collect? Cite the file.

### Verify it worked

Check that the answer identifies a violet badge and lists `onboarding.txt` below the reply. For longer documents, the citation can include a page or section. Check that location in the original file to verify the answer.

If **Search deeper** appears, choose it to try a more thorough search for that question. Use **Previous version** to return to the original answer. The chat stays on **Quick**. Choose **Auto** to let Pico decide how far to search for future questions. See [Choose how Pico answers](../webui/use-the-webui.md#choose-how-pico-answers).

## Interpret a search result

A `search_documents` call takes a `query` of 1–2,000 characters and an optional `limit` of 1–20 passages. To restrict a follow-up search to one file, pass the `document_id` from an earlier passage. This example asks for up to three passages.

```json
{"query": "first-day checklist", "limit": 3}
```

The result's `passages` array contains the extracted `text`, a `document_id` for the file, the folder's `source` name, and the file's relative `path`. A formatted document can also supply `section`, `first_page`, `last_page`, `sheet`, or `slide`. Use those fields to check a citation against the original.

## Troubleshooting

- **Enable Search…** is disabled. In **Accounts**, turn on **Require Sign-In** and confirm at least one person has an enabled account. If you selected a document Mac, check that it’s online.
- **Document search needs attention.** Check the index, available storage, and embedding model on the Mac shown in the **Search** row.
- **Some files couldn’t be indexed.** Check folder access and available storage, then choose **Rescan**. Look for an updated **Last scan** time.
- **The model never searches documents.** Choose a tool-capable model, check [the chat’s tool settings](../webui/use-the-webui.md#troubleshooting), and confirm the folder has finished scanning. Ask the model explicitly to search your documents.

## Next steps

- [Accounts and Tool Permissions](../accounts-and-tool-permissions.md)
- [Enable Built-in Tools](../enable-built-in-tools.md)
- [Use the WebUI](../webui/use-the-webui.md)
