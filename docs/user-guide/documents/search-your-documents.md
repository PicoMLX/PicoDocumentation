---
title: Search Your Documents
sidebar_position: 1
description: Search personal folders and shared libraries in Web Chat, check citations, and try a more thorough search for one answer.
---

Ask Pico to find a detail in your files and cite its source. If your administrator has already set up your document libraries, [try a search in Web Chat](#search-from-chat).

## Before you start

On the server Mac, require sign-in (**Settings → Server → Allow Access For → Only People You Invite**) and add at least one person. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md).

Pico uses Nemotron 3.5 Embed 1B (3.1 GB) to index text, images, and scanned pages. The Mac that builds the index needs internet access for the initial model download. To inspect charts, choose a vision-capable chat model. Text models receive recognized text.

## Enable document search {#connect-a-database}

1. Open **Settings → Documents** and turn on **Document Search**.
2. Review the confirmation and choose **Turn On**.
3. Check that **Indexed on** shows **This Mac**, then wait for each library to show **Up to date**. Pico leaves the original files in their folders.

### Index documents on a separate Mac

Choose a Mac you trust. Pairing alone sends no documents. When you turn on **Document Server**, the document Mac receives files from enabled libraries, future changes, and search queries. It stores extracted text, embeddings, and citation details. Anyone with administrative or disk access to that Mac may be able to read this data. Disconnecting while offline can leave indexed data on that Mac.

1. On the document Mac, open **Settings → Connected Macs**. If the Mac is in a [Mac Cluster](../networking/set-up-a-mac-cluster.md), leave the cluster first.
2. Turn on **Use this Mac as a document server** and confirm with **Turn On**. Keep the pane open while it shows the **Pairing key**, which works for five minutes.
3. On the server Mac, open **Settings → Connected Macs** and choose **Set Up…** next to **Document Server**. Select the other Mac, enter its pairing key, and choose **Connect**.
4. Turn on **Document Server** and confirm with **Send Files**. When the index is ready, check that **Indexed on** in **Settings → Documents** shows the document Mac.

To index on the server Mac again, turn off **Document Server** and confirm with **Build Index**. To end the pairing, open the **ⓘ** next to **Document Server** and choose **Disconnect…**.

### Rebuild an existing index

Open the **ⓘ** next to **Document Search**. To check all folders for changes, choose **Update Now**. If search is missing files, choose **Rebuild…**, then **Rebuild Index**.

To stop document search, turn off **Document Search** and confirm with **Turn Off**. Pico removes the index and keeps the original files.

## Link a person's folders

Each person has one private library. Its index covers **My Documents** and any additional folders you link for that person. The rest of their personal folder stays outside search.

1. In **Settings → Documents**, under **Personal Folders**, open the **ⓘ** next to
   the person's name.
2. Next to **My Documents**, choose **Show in Finder** to open the folder Pico indexes automatically.
3. To add an existing folder, choose **Link Folder…** and pick it. Pico indexes
   it read-only and leaves the source files in place.
4. To stop indexing a linked folder, choose **Unlink** next to it.

Pico indexes new and changed files and removes deleted files from search. Each personal or shared library shows its own status.

| Status | What to check |
| --- | --- |
| **Waiting to update** | Wait for the first update to finish before testing a search. |
| **Updating…** | Search may still return the previous version of a file. |
| **Up to date** | The last update succeeded. For a shared library, the **ⓘ** shows when. |
| **1 file not searchable** or more | Open a shared library's **ⓘ** and look under **Not Searchable**. |
| **Couldn’t update** | Check folder access and available storage, then choose **Update Now** as described above. |
| **Off** | Turn on the switch when ready. |

## Share a folder

Everyone you select can search all supported files in the folder, including future additions. Pico does not apply individual file permissions. Review the folder for sensitive files and misleading instructions before you share it.

1. Under **Shared Libraries**, choose **Add Library…**.
2. For a folder on the server Mac, click **Choose Folder…**, select the folder, and check **Library name**. If a document Mac processes the files, confirm that Pico can send it files and future changes. To use a folder offered by the document Mac instead, select that Mac under **Folder location** and choose the folder.
3. Under **Who can search**, set **Access** to **Selected people** and select the people who need access. **Administrators** includes future administrators. **Everyone signed in** includes people who join later. Automated accounts have no access.
4. Choose **Share Library** and check the audience listed under the library name.

Open the library's **ⓘ** to manage it. Choose **Change…** next to **Access** to change the audience. Choose **Remove Library…** and confirm to remove the library and keep its original files.

Before removing sensitive content, turn off the library's switch. For a personal library, this hides **My Documents** and all linked folders together. After editing, turn the switch on again. Previously saved answers stay in chat history.

## Search from chat

Once the index is active, a tool-capable model can use **Search Documents** (`search_documents`) to find passages in your private folders and libraries shared with you. The **Read-only actions** policy includes it. For a **Selected actions** policy, open **Settings → Tools → Allowed Actions** and allow **Search Documents**. See [Accounts and Tool Permissions](../accounts-and-tool-permissions.md#limit-tools-by-role).

### Try it now

1. Save a text file named `onboarding.txt` containing “The first-day checklist starts with collecting a violet badge” in **My Documents**. Wait for your folder to show **Up to date** under **Personal Folders**.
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

- **Sign-in required** appears instead of the switch. Choose **Require Sign-In…** or **Invite People…**, and confirm that at least one person can sign in.
- **Document Search Needs Attention.** Check the available storage and embedding model on the Mac shown next to **Indexed on**, then choose **Try Again**.
- **Document Search Is Unavailable.** Pico can’t reach the document Mac. Open Pico there, then choose **Try Again**. To rebuild locally, turn off **Document Server** in **Settings → Connected Macs** and confirm with **Build Index**. If the document Mac hosts shared folders, remove those libraries before switching. Mount the folders on the server Mac and add them again with the intended access.
- **Files are not searchable.** Check folder access and available storage. Open the **ⓘ** next to **Document Search** and choose **Update Now**, then look for **Up to date**.
- **The model never searches documents.** Choose a tool-capable model, check [the chat’s tool settings](../webui/use-the-webui.md#troubleshooting), and confirm the folder shows **Up to date**. Ask the model explicitly to search your documents.

## Next steps

- [Accounts and Tool Permissions](../accounts-and-tool-permissions.md)
- [Enable Built-in Tools](../enable-built-in-tools.md)
- [Use the WebUI](../webui/use-the-webui.md)
