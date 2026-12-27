---
title: Search documents in PicoOne
sidebar_position: 3
---

Use **This Mac** to search private documents. PicoOne extracts text with PicoDocs and stores its search index on your Mac. For documents on Pico AI Server, see [Search Your Documents](../documents/search-your-documents.md).

## Try a single file

1. Save a plain text file named `guide.txt` with the sentence `Use cobalt for the sign.`
2. Open a local chat with a chat model selected. Click the folder button beside **Message** to open **Document Libraries**.
3. Choose **Set Up Document Search** if prompted. The first setup downloads MiniLM, a separate model that helps find relevant passages.
4. Choose **Import Files…**, select `guide.txt` and wait for indexing. Turn on that library under **Search in this chat**.
5. Search for `cobalt` under **Preview passages**. Expand the numbered result. Click **Done** and ask `What color should the sign be? Cite the passage.`

## Verify it worked

Expand the numbered source below your question. Check that the excerpt contains the word `cobalt`. Compare the model’s answer with that text. Numbers identify the passages supplied for this question.

## Keep a folder up to date

Choose **Add Folder…** to follow a folder in place. PicoOne monitors changes while you use **This Mac**. Click **Rescan** after reconnecting a drive. An imported file is a copy, so changing its original leaves the copy unchanged.

Removing a library deletes its index and any private imported copy. The original survives. Excerpts already saved in chat history remain there. When you change chats, select the libraries again.

## Troubleshoot missing passages

Check the library status for a failed file, a disconnected volume or expired access. Reconnect the volume and choose **Rescan**. If access expired, remove the library and select the folder again. Use supported nonempty files up to 64 MB.
