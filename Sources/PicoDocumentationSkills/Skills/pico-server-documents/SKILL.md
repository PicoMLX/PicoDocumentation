---
name: pico-server-documents
description: "Set up private document search in Pico AI Server: index each person's My Documents and linked folders, share libraries with chosen readers, optionally process on a paired document Mac, and diagnose missing results or citations."
keywords:
  - Documents settings
  - search_documents
  - My Documents
  - Nemotron 3.5 Embed 1B
  - private folders
  - Shared Libraries
  - Connected Macs
  - document Mac
  - indexing status
  - document citations
---

# Search a person's documents

- Turn on **Settings → Accounts → Require Sign-In** and enable a human account; document search is per person and stays off until an eligible account exists. In **Settings → Documents → Document Libraries**, leave **Process documents on** set to **This Mac**, choose **Enable Search…**, and confirm **Build Index**. Pico downloads **Nemotron 3.5 Embed 1B** (3.1 GB) if needed and indexes text, images, and scanned PDF pages. Each private folder and shared library has its own index, and original files stay in place.
- Under **Private Folders**, pick the **Pico user**. Each person's **My Documents** folder is indexed automatically; choose **Link Folder…** to index an existing folder in place, or **Unlink** to stop. Use **Pause Search** and **Resume and Rescan** around sensitive edits. A folder's status line reads **Waiting for the first folder scan…**, **Updating…**, **Last scan _date_ · Indexed _n_ · Removed _n_**, or a failure asking you to check folder access and available storage. Choose **Rescan** to pick up changes, **Rebuild Index…** to rebuild, or **Turn Off…** to stop (originals are kept).
- Under **Shared Libraries**, choose **Add Shared Library…**, name it, pick a folder, and set **Access** to **Selected people**, **Administrators**, or **Everyone signed in**. Everyone in the audience can read evidence from every supported file in the folder, including files added later; Pico applies no per-file permissions. **Edit Access…** changes readers and **Remove…** takes the library down while keeping the original files.
- To keep indexing and search off the model-serving Mac, pair a document Mac under **Settings → Server → Connected Macs**, then set **Process documents on** to that **Document Mac**; switching rebuilds the index on the destination and search is unavailable until it finishes. Pairing a document Mac and running a **Mac Cluster** are mutually exclusive.
- Sign in as the person and ask a tool-capable model to search and cite a passage. The read-only **Search Documents** (`search_documents`) tool takes a `query` (1–2,000 characters) and an optional `limit` (1–20); pass a passage's `document_id` to search one file, or omit it to search everything that person can reach, including shared libraries. Results carry `text`, `document_id`, `citation`, `library`, `source`, `path`, and page/sheet/slide fields; a passage re-indexed after an edit is marked `updating` (or `update_failed`) with the `indexed_at` date. The **Read-only tools** policy includes the tool; a **Custom** policy must allow **Search Documents**.

[Search Your Documents](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/documents/search-your-documents.md)
