---
title: Search documents in PicoOne
sidebar_position: 3
---

## Add files to a message

1. Click **+** below **Message** and choose **Add Files…**. You can also press Command-O or drag files onto the message field.
2. Click a filename above your draft to preview its extracted text. Click the cross beside any file to remove it.
3. Type a question and send it. Expand a numbered source below your question to read the extracted text.

PicoOne uses PicoDocs on your Mac to read Word, Excel, PowerPoint, Pages, Numbers and Keynote files, PDFs, EPUB books and plain text. Use modern Office files such as DOCX and XLSX. Save iWork documents as single files. You can attach up to five files, each up to 16 MB, with 32 KB of extracted text in total. For longer documents, use a local library.

In **This Mac**, the text stays in the local chat. In a server chat, sending shares filenames and extracted text with the server shown above the message field. The original files stay on your Mac. The model gets the text for that question and its retries. Attach the file again to use it in a later question. Tools are off for document questions.

## Search a local library

Use **This Mac** to search private documents. PicoOne stores the search index on your Mac. For documents on Pico AI Server, see [Search Your Documents](../documents/search-your-documents.md).

1. Save a plain text file named `guide.txt` with the sentence `Use cobalt for the sign.`
2. Open a local chat with a chat model selected. Click **+** below **Message** and choose **Document Libraries…**.
3. Choose **Set Up Document Search** if prompted. The first setup downloads MiniLM, a separate model that helps find relevant passages.
4. Choose **Import Files…**, select `guide.txt` and wait for indexing. Turn on that library under **Search in this chat**.
5. Search for `cobalt` under **Preview passages**. Expand the numbered result. Click **Done** and ask `What color should the sign be? Cite the passage.`

## Verify it worked

Expand the numbered source below your question. Check that the excerpt contains the word `cobalt`. Compare the model’s answer with that text. Numbers identify the passages supplied for this question.

Click the cross beside a library to stop using it in this chat. Its index stays in **Document Libraries**. The saved question keeps its excerpts.

## Keep a folder up to date

Choose **Add Folder…** to follow a folder in place. PicoOne monitors changes while you use **This Mac**. Click **Rescan** after reconnecting a drive. An imported file is a copy, so changing its original leaves the copy unchanged.

Removing a library deletes its index and any private imported copy. The original survives. Excerpts already saved in chat history remain there. When you change chats, select the libraries again.

## Troubleshoot missing passages

Check the library status for a failed file, a disconnected volume or expired access. Reconnect the volume and choose **Rescan**. If access expired, remove the library and select the folder again. Use supported nonempty files up to 64 MB.
