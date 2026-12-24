---
name: pico-server-documents
description: "Set up and troubleshoot Pico document search on this Mac or a paired Mac. Explain which personal folders and shared libraries a person can search and how to check citations."
keywords:
  - Document Search
  - search_documents
  - My Documents
  - Personal Folders
  - Link Folder
  - Shared Libraries
  - Document Server
  - Connected Macs
  - document Mac
  - Nemotron
  - SyncRAG
  - document citations
---

# Search personal and shared documents

- Require sign-in (**Settings → Server → Allow Access For → Only People You Invite**) and have at least one person who can sign in. In **Settings → Documents**, turn on **Document Search** and confirm with **Turn On**. Check that **Indexed on** shows **This Mac**. The first download of Nemotron 3.5 Embed 1B (3.1 GB) needs internet access.
- Before switching to a document Mac, explain that it receives files from enabled libraries, changes and queries, and stores extracted text, embeddings and citation details. Use a Mac you trust that isn't in a Mac Cluster. On that Mac, open **Settings → Connected Macs**, turn on **Use this Mac as a document server**, and confirm with **Turn On** to see the **Pairing key**. On the server Mac, open **Settings → Connected Macs**, choose **Set Up…** next to **Document Server**, select the other Mac, enter the key within five minutes, and choose **Connect**. Pairing sends nothing. Turn on **Document Server** and confirm with **Send Files** to start indexing there. If the document Mac can't be reached, choose **Try Again** in **Settings → Documents**.
- Under **Personal Folders** in **Settings → Documents**, open the **ⓘ** next to a person. Choose **Show in Finder** to locate **My Documents** or **Link Folder…** to include another folder read-only. **Unlink** stops indexing a linked folder. These folders share one private index per person. The rest of the personal folder stays outside search.
- Under **Shared Libraries**, choose **Add Library…**. Under **Who can search**, choose **Selected people**, **Administrators**, or **Everyone signed in**, then **Share Library**. People in that audience can search all supported files in the folder, including future additions. Pico does not apply per-file permissions. Open the library's **ⓘ** and choose **Change…** next to **Access** to change the audience, or **Remove Library…** to stop sharing and keep the original files.
- Check the status next to the library. **Up to date** means the last update succeeded. If files are not searchable, open a shared library's **ⓘ** and look under **Not Searchable**. Check folder access and available storage, then open the **ⓘ** next to **Document Search** and choose **Update Now**. Before sensitive edits, turn off the library's switch to hide the entire library. Turn it on again afterward. Saved answers remain in chat history.
- Sign in as the person and ask a tool-capable model to find a known phrase and cite the file. Check the cited file and page or section against the original. The read-only `search_documents` tool searches that person's personal folders and permitted shared libraries. Pass a returned `document_id` to narrow a search to one file.
- Use a `query` of 1–2,000 characters and an optional `limit` of 1–20 passages. Omit `limit` for automatic selection. If `incomplete` is true, check for missing results or unresolved references and versions. An `updating` passage comes from an earlier version. Check `indexed_at` when available and look for `update_failed` if the replacement failed.
- For a **Selected actions** policy, allow **Search Documents** in **Settings → Tools** under **Allowed Actions**. The **Read-only actions** policy includes it.

[Search Your Documents](https://github.com/PicoMLX/PicoDocumentation/blob/master/docs/user-guide/documents/search-your-documents.md)
