---
name: pico-server-documents
description: "Set up and troubleshoot Pico document search on this Mac or a paired Mac. Explain which private folders and shared libraries a person can search and how to check citations."
keywords:
  - Document Libraries
  - search_documents
  - My Documents
  - Private Folders
  - Link Folder
  - Shared Libraries
  - Last scan
  - Connected Macs
  - document Mac
  - Nemotron
  - SyncRAG
  - document citations
---

# Search private and shared documents

- Turn on **Settings → Accounts → Require Sign-In** and enable a human account. In **Settings → Documents → Document Libraries**, set **Process documents on** to **This Mac**, choose **Enable Search…**, then **Build Index**. Check that **Search** shows **On This Mac**. The first download of Nemotron 3.5 Embed 1B (3.1 GB) needs internet access.
- Before switching to a document Mac, explain that it receives files from enabled libraries, changes and queries, and stores extracted text, embeddings and citation details. Pair a trusted Mac in **Settings → Server → Connected Macs**. The Mac offering processing must leave Mac Cluster first. Choose it under **Process documents on**, select **Switch to Document Mac…**, and confirm with **Build Index**. If it goes offline, try **Retry Connection** or check the pairing under **Connected Macs…**.
- Under **Private Folders**, select the **Pico user**. Choose **Show in Finder** to locate **My Documents** or **Link Folder…** to include another folder read-only. **Unlink** stops indexing a linked folder. These folders share one private index per person. The rest of the personal folder stays outside search.
- Under **Shared Libraries**, choose **Add Shared Library…**. Under **Who can search**, choose **Selected people**, **Administrators**, or **Everyone signed in**, then **Share Library**. People in that audience can search all supported files in the folder, including future additions. Pico does not apply per-file permissions. Use **Edit Access…** to change the audience or **Remove…** to stop sharing and keep the original files.
- Check **Last scan** for the library. If some files couldn’t be indexed, check folder access and available storage, then choose **Rescan**. Before sensitive edits, use **Pause Search** to hide the entire library. Choose **Resume and Rescan** afterward. Saved answers remain in chat history.
- Sign in as the person and ask a tool-capable model to find a known phrase and cite the file. Check the cited file and page or section against the original. The read-only `search_documents` tool searches that person's private folders and permitted shared libraries. Pass a returned `document_id` to narrow a search to one file.
- Use a `query` of 1–2,000 characters and an optional `limit` of 1–20 passages. Omit `limit` for automatic selection. If `incomplete` is true, check for missing results or unresolved references and versions. An `updating` passage comes from an earlier version. Check `indexed_at` when available and look for `update_failed` if the replacement failed.
- For a **Custom** role policy, allow **Search Documents** under **Settings → Tools → Server Tools → Role permissions**. The **Read-only tools** policy includes it.

[Search Your Documents](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/documents/search-your-documents.md)
